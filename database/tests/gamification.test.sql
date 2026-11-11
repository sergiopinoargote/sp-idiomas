-- Pruebas de 001_gamification.sql. Ejecutar en el SQL Editor de Supabase después
-- de la migración. Todo ocurre dentro de una transacción que termina en ROLLBACK,
-- así que no deja datos. Si algún ASSERT falla, el script se detiene con su mensaje.
BEGIN;

INSERT INTO auth.users (id, email)
VALUES ('00000000-0000-4000-8000-000000000001', 'prueba-gamificacion@example.invalid');

SELECT set_config('request.jwt.claim.sub', '00000000-0000-4000-8000-000000000001', true);
SELECT set_config('request.jwt.claims', '{"sub":"00000000-0000-4000-8000-000000000001","role":"authenticated"}', true);

-- El alta creó el perfil.
DO $$ BEGIN
  ASSERT (SELECT count(*) FROM profiles WHERE user_id = '00000000-0000-4000-8000-000000000001') = 1,
    'el trigger debe crear el perfil';
END $$;

SET LOCAL ROLE authenticated;

DO $$
DECLARE
  r record;
  lesson_a text := 'course-it-es-a1-saludos-saludos-1';
  lesson_b text := 'course-it-es-a1-saludos-saludos-2';
  affected int;
BEGIN
  -- Primera vez sin errores: 15 XP y racha 1.
  SELECT * INTO r FROM complete_lesson(lesson_a, 0);
  ASSERT r.total_xp = 15 AND r.xp_gained = 15 AND r.streak = 1, 'primera lección sin errores: 15 XP, racha 1';

  -- Repetir la misma lección no da XP.
  SELECT * INTO r FROM complete_lesson(lesson_a, 0);
  ASSERT r.total_xp = 15 AND r.xp_gained = 0 AND r.streak = 1, 'repetir no suma XP ni racha';

  -- Otra lección con errores: 10 XP, la racha del día no cambia.
  SELECT * INTO r FROM complete_lesson(lesson_b, 3);
  ASSERT r.total_xp = 25 AND r.xp_gained = 10 AND r.streak = 1, 'lección con errores: 10 XP';

  -- Lección inexistente.
  BEGIN
    PERFORM complete_lesson('no-existe', 0);
    ASSERT false, 'una lección inexistente debe fallar';
  EXCEPTION WHEN raise_exception THEN
    ASSERT SQLERRM = 'invalid_lesson', 'código esperado invalid_lesson, recibido ' || SQLERRM;
  END;

  -- El cliente no puede escribir XP directamente.
  BEGIN
    UPDATE profiles SET xp = 9999;
    GET DIAGNOSTICS affected = ROW_COUNT;
    ASSERT affected = 0, 'un UPDATE directo no debe modificar filas';
  EXCEPTION WHEN insufficient_privilege THEN
    NULL; -- rechazado por permisos: también es correcto
  END;
  ASSERT (SELECT xp FROM profiles) = 25, 'el XP sigue intacto tras el intento de escritura directa';

  -- Tampoco puede insertar ni borrar progreso o perfiles a mano.
  BEGIN
    INSERT INTO learner_progress (user_id, lesson_id, completed_at)
    VALUES ('00000000-0000-4000-8000-000000000001', 'course-it-es-a1-saludos-saludos-3', now());
    ASSERT false, 'un INSERT directo en learner_progress debe fallar';
  EXCEPTION WHEN insufficient_privilege THEN
    NULL;
  END;
  BEGIN
    DELETE FROM learner_progress;
    GET DIAGNOSTICS affected = ROW_COUNT;
    ASSERT affected = 0, 'un DELETE directo no debe borrar filas';
  EXCEPTION WHEN insufficient_privilege THEN
    NULL;
  END;
  BEGIN
    INSERT INTO profiles (user_id, xp) VALUES ('00000000-0000-4000-8000-000000000002', 9999);
    ASSERT false, 'un INSERT directo en profiles debe fallar';
  EXCEPTION WHEN insufficient_privilege THEN
    NULL;
  END;

  -- Solo ve su propio perfil y su propio progreso.
  ASSERT (SELECT count(*) FROM profiles) = 1, 'RLS: solo el perfil propio';
  ASSERT (SELECT count(*) FROM learner_progress) = 2, 'RLS: solo el progreso propio';

  -- Validación del perfil.
  PERFORM update_profile('Ana_2', 'America/Guayaquil');
  ASSERT (SELECT display_name || '|' || tz FROM profiles) = 'Ana_2|America/Guayaquil', 'perfil actualizado';
  BEGIN
    PERFORM update_profile('<script>', NULL);
    ASSERT false, 'un nombre con símbolos debe fallar';
  EXCEPTION WHEN raise_exception THEN
    ASSERT SQLERRM = 'invalid_name', 'código esperado invalid_name, recibido ' || SQLERRM;
  END;
  BEGIN
    PERFORM update_profile(NULL, 'Marte/Olympus');
    ASSERT false, 'una zona horaria inexistente debe fallar';
  EXCEPTION WHEN raise_exception THEN
    ASSERT SQLERRM = 'invalid_tz', 'código esperado invalid_tz, recibido ' || SQLERRM;
  END;
END $$;

-- Racha: se manipula la fecha con el rol propietario y se comprueba con el de la persona.
RESET ROLE;
UPDATE profiles SET streak_current = 4, tz = 'UTC',
  last_active_date = (now() AT TIME ZONE 'UTC')::date - 1
WHERE user_id = '00000000-0000-4000-8000-000000000001';
SET LOCAL ROLE authenticated;
DO $$ BEGIN
  ASSERT (SELECT streak FROM touch_streak()) = 5, 'actividad al día siguiente: la racha sube';
  ASSERT (SELECT streak FROM touch_streak()) = 5, 'segunda actividad el mismo día: la racha se mantiene';
  ASSERT (SELECT xp FROM profiles) = 25, 'touch_streak no da XP';
END $$;

RESET ROLE;
UPDATE profiles SET last_active_date = (now() AT TIME ZONE 'UTC')::date - 3
WHERE user_id = '00000000-0000-4000-8000-000000000001';
SET LOCAL ROLE authenticated;
DO $$ BEGIN
  ASSERT (SELECT streak FROM touch_streak()) = 1, 'tres días sin actividad: la racha vuelve a 1';
  ASSERT (SELECT streak_longest FROM profiles) = 5, 'la mejor racha se conserva';
END $$;

RESET ROLE;
UPDATE profiles SET streak_current = 7, last_active_date = (now() AT TIME ZONE 'UTC')::date + 1
WHERE user_id = '00000000-0000-4000-8000-000000000001';
SET LOCAL ROLE authenticated;
DO $$ BEGIN
  ASSERT (SELECT streak FROM touch_streak()) = 7, 'fecha futura (cambio de zona): la racha se conserva';
END $$;

RESET ROLE;
UPDATE profiles SET streak_current = 7, last_active_date = (now() AT TIME ZONE 'UTC')::date + 400
WHERE user_id = '00000000-0000-4000-8000-000000000001';
SET LOCAL ROLE authenticated;
DO $$ BEGIN
  ASSERT (SELECT streak FROM touch_streak()) = 7, 'fecha muy adelantada: la racha se conserva';
  ASSERT (SELECT last_active_date FROM profiles) = (now() AT TIME ZONE 'UTC')::date,
    'fecha muy adelantada: se corrige a hoy para no congelar la racha';
END $$;

-- Sin sesión no se puede ejecutar nada.
RESET ROLE;
SET LOCAL ROLE anon;
DO $$ BEGIN
  BEGIN
    PERFORM complete_lesson('course-it-es-a1-saludos-saludos-1', 0);
    ASSERT false, 'anon no debe poder completar lecciones';
  EXCEPTION WHEN insufficient_privilege THEN
    NULL;
  END;
  ASSERT (SELECT count(*) FROM lessons) > 0, 'el contenido es de lectura pública';
END $$;

RESET ROLE;
SELECT 'Todas las pruebas de gamificación pasaron' AS resultado;
ROLLBACK;
