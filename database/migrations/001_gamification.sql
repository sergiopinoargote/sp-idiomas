-- Gamificación y seguridad de SP Idiomas.
-- Requisitos: schema.sql aplicado y los archivos de database/seed/ cargados.
-- Se puede ejecutar más de una vez sin efectos secundarios.

-- 1. Perfil con XP y racha -------------------------------------------------

CREATE TABLE IF NOT EXISTS profiles (
  user_id uuid PRIMARY KEY REFERENCES auth.users(id) ON DELETE CASCADE,
  display_name text CHECK (display_name IS NULL OR display_name ~ '^[[:alnum:] _-]{2,30}$'),
  tz text NOT NULL DEFAULT 'UTC',
  xp integer NOT NULL DEFAULT 0 CHECK (xp >= 0),
  streak_current integer NOT NULL DEFAULT 0 CHECK (streak_current >= 0),
  streak_longest integer NOT NULL DEFAULT 0 CHECK (streak_longest >= 0),
  last_active_date date,
  created_at timestamptz NOT NULL DEFAULT now()
);

DO $$
BEGIN
  IF NOT EXISTS (SELECT 1 FROM pg_constraint WHERE conname = 'learner_progress_user_fk') THEN
    ALTER TABLE learner_progress
      ADD CONSTRAINT learner_progress_user_fk
      FOREIGN KEY (user_id) REFERENCES auth.users(id) ON DELETE CASCADE;
  END IF;
END $$;

-- 2. Alta automática del perfil --------------------------------------------

CREATE OR REPLACE FUNCTION public.handle_new_user()
RETURNS trigger
LANGUAGE plpgsql SECURITY DEFINER SET search_path = public, pg_temp AS $$
BEGIN
  INSERT INTO profiles (user_id) VALUES (NEW.id) ON CONFLICT (user_id) DO NOTHING;
  RETURN NEW;
END $$;

DROP TRIGGER IF EXISTS on_auth_user_created ON auth.users;
CREATE TRIGGER on_auth_user_created
  AFTER INSERT ON auth.users
  FOR EACH ROW EXECUTE FUNCTION public.handle_new_user();

INSERT INTO profiles (user_id)
SELECT id FROM auth.users
ON CONFLICT (user_id) DO NOTHING;

-- 3. Row Level Security -----------------------------------------------------
-- Datos personales: solo lectura de las filas propias. No hay políticas de
-- INSERT, UPDATE ni DELETE, así que el cliente no puede escribir XP ni racha;
-- las únicas escrituras pasan por las funciones SECURITY DEFINER de abajo.

ALTER TABLE profiles ENABLE ROW LEVEL SECURITY;
ALTER TABLE learner_progress ENABLE ROW LEVEL SECURITY;

DROP POLICY IF EXISTS profiles_select_own ON profiles;
CREATE POLICY profiles_select_own ON profiles
  FOR SELECT TO authenticated USING (auth.uid() = user_id);

DROP POLICY IF EXISTS learner_progress_select_own ON learner_progress;
CREATE POLICY learner_progress_select_own ON learner_progress
  FOR SELECT TO authenticated USING (auth.uid() = user_id);

REVOKE INSERT, UPDATE, DELETE, TRUNCATE ON profiles, learner_progress FROM anon, authenticated;
REVOKE ALL ON profiles, learner_progress FROM anon;
GRANT SELECT ON profiles, learner_progress TO authenticated;

-- Contenido: lectura pública, sin escritura desde el cliente.
DO $$
DECLARE
  content_table text;
BEGIN
  FOREACH content_table IN ARRAY ARRAY[
    'courses', 'levels', 'units', 'lessons', 'vocabularies', 'exercises', 'course_resources', 'projects'
  ] LOOP
    EXECUTE format('ALTER TABLE %I ENABLE ROW LEVEL SECURITY', content_table);
    EXECUTE format('DROP POLICY IF EXISTS %I ON %I', content_table || '_public_read', content_table);
    EXECUTE format('CREATE POLICY %I ON %I FOR SELECT USING (true)', content_table || '_public_read', content_table);
    EXECUTE format('REVOKE INSERT, UPDATE, DELETE, TRUNCATE ON %I FROM anon, authenticated', content_table);
    EXECUTE format('GRANT SELECT ON %I TO anon, authenticated', content_table);
  END LOOP;
END $$;

-- 4. Reglas de racha --------------------------------------------------------

CREATE OR REPLACE FUNCTION public.next_streak(p_streak int, p_last date, p_today date)
RETURNS int
LANGUAGE sql IMMUTABLE AS $$
  SELECT CASE
    WHEN p_last IS NULL THEN 1
    WHEN p_last >= p_today THEN greatest(p_streak, 1)  -- ya practicó hoy (o el reloj retrocedió)
    WHEN p_last = p_today - 1 THEN p_streak + 1        -- día consecutivo
    ELSE 1                                             -- racha rota
  END;
$$;

-- 5. Completar una lección: única vía para ganar XP -------------------------

CREATE OR REPLACE FUNCTION public.complete_lesson(p_lesson_id text, p_mistakes int DEFAULT 0)
RETURNS TABLE (total_xp int, xp_gained int, streak int)
LANGUAGE plpgsql SECURITY DEFINER SET search_path = public, pg_temp AS $$
DECLARE
  v_uid uuid := auth.uid();
  v_today date;
  v_last date;
  v_streak int;
  v_gain int := 0;
BEGIN
  IF v_uid IS NULL THEN
    RAISE EXCEPTION 'not_authenticated';
  END IF;
  IF p_lesson_id IS NULL OR NOT EXISTS (SELECT 1 FROM lessons l WHERE l.id = p_lesson_id) THEN
    RAISE EXCEPTION 'invalid_lesson';
  END IF;

  INSERT INTO profiles (user_id) VALUES (v_uid) ON CONFLICT (user_id) DO NOTHING;

  -- FOR UPDATE serializa las llamadas simultáneas de la misma persona.
  SELECT (now() AT TIME ZONE p.tz)::date, p.last_active_date, p.streak_current
    INTO v_today, v_last, v_streak
    FROM profiles p WHERE p.user_id = v_uid FOR UPDATE;

  -- Idempotente: el XP solo se otorga la primera vez que se completa la lección.
  INSERT INTO learner_progress AS lp (user_id, lesson_id, completed_at)
  VALUES (v_uid, p_lesson_id, now())
  ON CONFLICT (user_id, lesson_id) DO UPDATE
    SET completed_at = now(), updated_at = now()
    WHERE lp.completed_at IS NULL;
  IF FOUND THEN
    v_gain := 10 + CASE WHEN coalesce(p_mistakes, 0) <= 0 THEN 5 ELSE 0 END;
  END IF;

  v_streak := next_streak(v_streak, v_last, v_today);

  RETURN QUERY
  UPDATE profiles p SET
    xp = p.xp + v_gain,
    streak_current = v_streak,
    streak_longest = greatest(p.streak_longest, v_streak),
    -- Un día de adelanto (cambio de zona horaria) se respeta; una fecha más lejana se corrige a hoy.
    last_active_date = CASE WHEN p.last_active_date = v_today + 1 THEN p.last_active_date ELSE v_today END
  WHERE p.user_id = v_uid
  RETURNING p.xp, v_gain, p.streak_current;
END $$;

-- 6. Actividad sin XP (repaso de errores) -----------------------------------

CREATE OR REPLACE FUNCTION public.touch_streak()
RETURNS TABLE (streak int)
LANGUAGE plpgsql SECURITY DEFINER SET search_path = public, pg_temp AS $$
DECLARE
  v_uid uuid := auth.uid();
  v_today date;
  v_last date;
  v_streak int;
BEGIN
  IF v_uid IS NULL THEN
    RAISE EXCEPTION 'not_authenticated';
  END IF;

  INSERT INTO profiles (user_id) VALUES (v_uid) ON CONFLICT (user_id) DO NOTHING;

  SELECT (now() AT TIME ZONE p.tz)::date, p.last_active_date, p.streak_current
    INTO v_today, v_last, v_streak
    FROM profiles p WHERE p.user_id = v_uid FOR UPDATE;

  v_streak := next_streak(v_streak, v_last, v_today);

  RETURN QUERY
  UPDATE profiles p SET
    streak_current = v_streak,
    streak_longest = greatest(p.streak_longest, v_streak),
    -- Un día de adelanto (cambio de zona horaria) se respeta; una fecha más lejana se corrige a hoy.
    last_active_date = CASE WHEN p.last_active_date = v_today + 1 THEN p.last_active_date ELSE v_today END
  WHERE p.user_id = v_uid
  RETURNING p.streak_current;
END $$;

-- 7. Nombre visible y zona horaria ------------------------------------------
-- Un argumento NULL deja el valor actual sin cambios.

CREATE OR REPLACE FUNCTION public.update_profile(p_display_name text DEFAULT NULL, p_tz text DEFAULT NULL)
RETURNS void
LANGUAGE plpgsql SECURITY DEFINER SET search_path = public, pg_temp AS $$
DECLARE
  v_uid uuid := auth.uid();
  v_name text := btrim(p_display_name);
BEGIN
  IF v_uid IS NULL THEN
    RAISE EXCEPTION 'not_authenticated';
  END IF;
  IF v_name IS NOT NULL AND v_name !~ '^[[:alnum:] _-]{2,30}$' THEN
    RAISE EXCEPTION 'invalid_name';
  END IF;
  IF p_tz IS NOT NULL AND NOT EXISTS (SELECT 1 FROM pg_timezone_names WHERE name = p_tz) THEN
    RAISE EXCEPTION 'invalid_tz';
  END IF;

  INSERT INTO profiles (user_id) VALUES (v_uid) ON CONFLICT (user_id) DO NOTHING;

  UPDATE profiles p SET
    display_name = coalesce(v_name, p.display_name),
    tz = coalesce(p_tz, p.tz)
  WHERE p.user_id = v_uid;
END $$;

-- 8. Permisos de ejecución ---------------------------------------------------

REVOKE EXECUTE ON FUNCTION public.handle_new_user() FROM PUBLIC, anon, authenticated;
REVOKE EXECUTE ON FUNCTION public.next_streak(int, date, date) FROM PUBLIC, anon, authenticated;
REVOKE EXECUTE ON FUNCTION public.complete_lesson(text, int) FROM PUBLIC, anon;
REVOKE EXECUTE ON FUNCTION public.touch_streak() FROM PUBLIC, anon;
REVOKE EXECUTE ON FUNCTION public.update_profile(text, text) FROM PUBLIC, anon;
GRANT EXECUTE ON FUNCTION public.complete_lesson(text, int) TO authenticated;
GRANT EXECUTE ON FUNCTION public.touch_streak() TO authenticated;
GRANT EXECUTE ON FUNCTION public.update_profile(text, text) TO authenticated;
