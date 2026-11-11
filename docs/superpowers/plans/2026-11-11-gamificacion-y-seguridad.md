# Gamificación y seguridad de SP Idiomas — plan de implementación

> **For agentic workers:** REQUIRED SUB-SKILL: Use superpowers:subagent-driven-development (recommended) or superpowers:executing-plans to implement this plan task-by-task. Steps use checkbox (`- [ ]`) syntax for tracking.

**Goal:** Añadir racha, XP, niveles, desbloqueo y feedback animado a la PWA, con cuentas y persistencia segura en Supabase, sin romper el modo invitado ni el uso sin conexión.

**Architecture:** La PWA sigue siendo estática. La lógica de juego vive en un módulo puro probado con `node --test`; la interfaz la consume desde `script.js`. Supabase aporta Auth y Postgres con RLS; el cliente solo lee sus filas y toda escritura pasa por funciones RPC `security definer`.

**Tech Stack:** HTML, CSS y JavaScript sin framework ni bundler (scripts clásicos con `defer`), service worker, Node 26 solo para pruebas y scripts, supabase-js 2 copiado en `vendor/`, PostgreSQL de Supabase.

**Spec:** `docs/superpowers/specs/2026-11-11-gamificacion-y-seguridad-design.md`

## Global Constraints

- Sin dependencias de npm ni paso de compilación. No se crea `package.json`.
- Los módulos nuevos se cargan como scripts clásicos y exponen un global (`window.Gamification`, `window.Effects`, `window.Api`); además hacen `module.exports` cuando existe `module`, para poder probarlos en Node.
- Todo texto visible va en español y se pinta con `textContent`. Prohibido `innerHTML` con datos.
- XP por lección: 10, más 5 sin errores, solo la primera vez. Nivel: `floor(sqrt(xp / 50)) + 1`.
- Clave de estado de juego: `idiomas-sp-game-v1`. Las claves de progreso por curso no cambian.
- Proyecto Supabase: `https://ggcmeakozqbaqjnogpnu.supabase.co`. La clave `service_role` nunca entra en el repositorio.
- Con `SUPABASE_ANON_KEY` vacía la app debe funcionar completa en modo invitado, sin errores en consola.
- Cada archivo nuevo que cargue el navegador se añade a `APP_ASSETS` de `sw.js` y se sube `CACHE_NAME` en la misma tarea.
- Las animaciones nuevas quedan cubiertas por el bloque `prefers-reduced-motion` de `style.css:1149`.
- La carpeta no es un repositorio git. Los pasos «Commit» se omiten salvo que se inicialice uno antes de empezar.
- Pruebas: `node --test tests/` desde la raíz. Servidor local para pruebas manuales: `python3 -m http.server 8080`.

## Review Focus

1. **Estado local corrupto o manipulado** (`xp` negativo, texto en lugar de número, `pending` que no es lista): la app arranca con valores por defecto, sin excepción. Prueba en la tarea 1.
2. **Reloj o zona horaria que retrocede** (la última fecha activa queda en el futuro): la racha se conserva, no se reinicia. Pruebas en las tareas 1 y 5.
3. **Progreso anterior al desbloqueo** (lecciones completadas salteadas): todo lo que la persona ya alcanzó sigue abierto. Prueba en la tarea 1.
4. **Doble pulsación en «Terminar lección» o dos pestañas**: el XP se otorga una vez y la cola no guarda duplicados. Pruebas en las tareas 1, 5 y 6.
5. **Fallo de red a mitad de sincronización**: lo enviado sale de la cola, lo pendiente se conserva y se reintenta; la pantalla final nunca se bloquea. Prueba en la tarea 6.

---

### Task 1: Lógica de juego pura

**Files:**
- Create: `gamification.js`
- Test: `tests/gamification.test.js`

**Interfaces:**
- Produces (en `window.Gamification` y `module.exports`):
  - `levelFromXp(xp: number): number`
  - `xpForLevel(level: number): number` → `50 * (level - 1) ** 2`
  - `levelProgress(xp): { level, current, needed, percent }` (`current` = XP dentro del nivel, `needed` = XP que mide el nivel, `percent` entero 0–100)
  - `lessonXp({ firstTime: boolean, mistakes: number }): number`
  - `localDateKey(date: Date): string` → `YYYY-MM-DD` en hora local del dispositivo
  - `nextStreak({ streak, lastActiveDate }, today: string): number`
  - `displayStreak({ streak, lastActiveDate }, today: string): number` → 0 si la última actividad es anterior a ayer
  - `isUnlocked(index: number, completedIndexes: number[]): boolean`
  - `sanitizeState(raw: unknown): GameState`, con `GameState = { xp: number, streak: number, lastActiveDate: string | null, pending: { id: string, mistakes: number }[], syncedUserId: string | null }`
  - `applyCompletion(state, { firstTime, mistakes, today }): { state: GameState, xpGained: number }` (no muta la entrada)
  - `applyActivity(state, today): GameState` (solo racha)

- [ ] **Step 1: Escribir las pruebas que fallan** en `tests/gamification.test.js` con `node:test` y `node:assert/strict`:

```js
test("niveles", () => {
  assert.deepEqual([0, 49, 50, 199, 200, 450].map(G.levelFromXp), [1, 1, 2, 2, 3, 4]);
  assert.deepEqual(G.levelProgress(125), { level: 2, current: 75, needed: 150, percent: 50 });
});
test("xp por lección", () => {
  assert.equal(G.lessonXp({ firstTime: true, mistakes: 0 }), 15);
  assert.equal(G.lessonXp({ firstTime: true, mistakes: 3 }), 10);
  assert.equal(G.lessonXp({ firstTime: false, mistakes: 0 }), 0);
});
test("racha", () => {
  const s = (lastActiveDate, streak = 4) => ({ streak, lastActiveDate });
  assert.equal(G.nextStreak(s(null, 0), "2026-11-11"), 1);
  assert.equal(G.nextStreak(s("2026-11-11"), "2026-11-11"), 4);
  assert.equal(G.nextStreak(s("2026-11-10"), "2026-11-11"), 5);
  assert.equal(G.nextStreak(s("2026-11-08"), "2026-11-11"), 1);
  assert.equal(G.nextStreak(s("2026-10-31"), "2026-11-01"), 5);   // cambio de mes
  assert.equal(G.nextStreak(s("2026-11-12"), "2026-11-11"), 4);   // reloj atrasado: se conserva
  assert.equal(G.displayStreak(s("2026-11-08"), "2026-11-11"), 0);
  assert.equal(G.displayStreak(s("2026-11-10"), "2026-11-11"), 4);
});
test("desbloqueo", () => {
  assert.equal(G.isUnlocked(0, []), true);
  assert.equal(G.isUnlocked(1, []), false);
  assert.equal(G.isUnlocked(1, [0]), true);
  assert.equal(G.isUnlocked(3, [0, 4]), true);    // progreso salteado anterior
  assert.equal(G.isUnlocked(6, [0, 4]), false);
});
test("estado corrupto vuelve a valores por defecto", () => {
  const empty = { xp: 0, streak: 0, lastActiveDate: null, pending: [], syncedUserId: null };
  for (const raw of [null, "x", [], { xp: -5, streak: "9", pending: "no" }, { xp: NaN }]) {
    assert.deepEqual(G.sanitizeState(raw), empty);
  }
  assert.deepEqual(
    G.sanitizeState({ xp: 30.7, streak: 2, lastActiveDate: "2026-11-10",
      pending: [{ id: "a", mistakes: 1 }, { id: 5 }, { id: "a", mistakes: 0 }] }).pending,
    [{ id: "a", mistakes: 1 }]);                   // descarta inválidos y duplicados
});
test("applyCompletion no muta y solo premia la primera vez", () => {
  const before = G.sanitizeState({ xp: 40, streak: 1, lastActiveDate: "2026-11-10" });
  const first = G.applyCompletion(before, { firstTime: true, mistakes: 0, today: "2026-11-11" });
  assert.equal(first.xpGained, 15);
  assert.deepEqual([first.state.xp, first.state.streak, first.state.lastActiveDate], [55, 2, "2026-11-11"]);
  assert.equal(before.xp, 40);
  const again = G.applyCompletion(first.state, { firstTime: false, mistakes: 0, today: "2026-11-11" });
  assert.deepEqual([again.xpGained, again.state.xp, again.state.streak], [0, 55, 2]);
});
```

- [ ] **Step 2: Ejecutar** `node --test tests/` → falla porque `gamification.js` no existe.
- [ ] **Step 3: Implementar `gamification.js`.** `sanitizeState` trunca `xp` a entero y acepta `lastActiveDate` solo con forma `YYYY-MM-DD`. La diferencia de días se calcula con `Date.UTC` sobre las partes de la fecha, no restando milisegundos de fechas locales.
- [ ] **Step 4: Ejecutar** `node --test tests/` → todo en verde.

### Task 2: Efectos y feedback inmediato

**Files:**
- Create: `effects.js`
- Modify: `script.js` (`verifyAnswer`, `renderStep`, `startLesson`, `startReview`), `style.css`, `index.html` (etiqueta `script` y contador de combo en `.header` de la lección), `sw.js`

**Interfaces:**
- Produces (`window.Effects`):
  - `playFx(element: Element, className: "fx-shake" | "fx-pop"): void` (reinicia la animación si ya estaba puesta)
  - `countUp(element: Element, from: number, to: number, ms = 600): void` (con `prefers-reduced-motion` escribe el valor final directamente)
  - `buzz(ms = 80): void` (usa `navigator.vibrate` si existe)
  - `chime(): void` (tono corto con Web Audio; no hace nada si `localStorage["idiomas-sp-sound"] !== "on"`)
- Produces (en `script.js`): variables de módulo `lessonMistakes: number` y `combo: number`, puestas a 0 en `startLesson` y `startReview`.

- [ ] **Step 1:** Crear `effects.js` con las cuatro funciones y añadir `@keyframes shake` y `@keyframes pop` con las clases `.fx-shake` y `.fx-pop` (0,3 s) y el estilo `.option-btn.is-correct` en `style.css`.
- [ ] **Step 2:** En `verifyAnswer` (`script.js:1117`): en las dos ramas de error, `lessonMistakes += 1`, `combo = 0`, `Effects.playFx(answerArea, "fx-shake")`, `Effects.buzz()`. En el acierto, `combo += 1`, `Effects.playFx(feedbackText, "fx-pop")`, `Effects.chime()` y clase `is-correct` en el botón con `aria-pressed="true"`.
- [ ] **Step 3:** Añadir `<span class="combo" id="comboCount" aria-live="polite">` junto a `#stepCount`; mostrar «🔥 ×N» cuando `combo >= 2` y ocultarlo en otro caso. Actualizarlo desde `verifyAnswer` y `renderStep`.
- [ ] **Step 4:** Cargar `effects.js` y `gamification.js` antes de `script.js` en `index.html`; añadirlos a `APP_ASSETS` y subir `CACHE_NAME` a `idiomas-app-v24`.
- [ ] **Step 5: Verificar en navegador** (`python3 -m http.server 8080`): en una lección de italiano A1, una respuesta incorrecta sacude el área y pone el combo en cero; dos correctas seguidas muestran «🔥 ×2»; la consola no muestra errores.

### Task 3: Estado de juego, cabecera y pantalla de fin de lección

**Files:**
- Modify: `script.js` (`continueLesson` en `script.js:1190`, arranque al final del archivo), `index.html` (cabecera y nueva sección `#completeScreen`), `style.css`

**Interfaces:**
- Consumes: todo `Gamification` de la tarea 1; `Effects.countUp` de la tarea 2; `lessonMistakes` de la tarea 2.
- Produces (en `script.js`):
  - `let game: GameState`, `loadGame(): GameState`, `saveGame(): boolean` (mismo patrón `try/catch` que `saveProgress`)
  - `renderHud(): void` → pinta `#hudStreak`, `#hudXp`, `#hudLevel`
  - `showCompletion({ xpGained, totalXp, streak }): void` → muestra `#completeScreen`
  - `finishLesson(lesson): Promise<void>` → único punto que cierra una lección normal
  - `finishReview(): void` → cierra un repaso (racha sin XP)
  - `screens.complete`

- [ ] **Step 1:** En `index.html`, sustituir `<span class="free-label">Gratis</span>` por un grupo `.hud` con `#hudStreak` («🔥 0»), `#hudXp` («⭐ 0 XP») y `#hudLevel` («Nivel 1»), cada uno con `aria-label` descriptivo. Añadir `<section class="screen" id="completeScreen" hidden>` con título «¡Lección completada!», `#completeXp`, `#completeStreak`, una barra `.progress-bar` hacia el siguiente nivel con su texto `#completeLevelText`, y el botón `#completeContinue` («Continuar»).
- [ ] **Step 2:** Implementar `loadGame`/`saveGame` con `Gamification.sanitizeState` y `renderHud` (la racha mostrada usa `displayStreak` con `localDateKey(new Date())`). Llamar a `renderHud()` en el arranque.
- [ ] **Step 3:** Implementar `finishLesson(lesson)`: calcula `firstTime` antes de añadir la lección a `progress.completedLessons`, guarda el progreso como hoy, aplica `applyCompletion`, guarda, llama a `renderHud()` y a `showCompletion`. Una bandera `isFinishing` hace que una segunda llamada mientras la primera sigue en curso no haga nada. `finishReview()` aplica `applyActivity` y vuelve al curso.
- [ ] **Step 4:** En `continueLesson`, sustituir el bloque final (`script.js:1221-1229`) por `isReviewSession ? finishReview() : finishLesson(current.lesson)`. `#completeContinue` vuelve al curso con `renderCourse()`.
- [ ] **Step 5:** `showCompletion` anima `#completeXp` con `Effects.countUp(el, 0, xpGained)`, y la barra de nivel desde el porcentaje anterior al nuevo; si se subió de nivel, el texto dice «¡Subiste al nivel N!». El foco pasa al título de la pantalla.
- [ ] **Step 6: Verificar en navegador:** terminar una lección nueva sin errores muestra +15 XP y racha 1; repetirla muestra +0 XP; tras recargar, la cabecera conserva los valores; con `localStorage["idiomas-sp-game-v1"] = "{roto"` la app arranca en 0 sin excepción.

### Task 4: Desbloqueo de lecciones

**Files:**
- Modify: `script.js` (`renderCourse` en `script.js:289`, `startLesson` en `script.js:768`), `style.css`

**Interfaces:**
- Consumes: `Gamification.isUnlocked`, `availableLessons`, `progress.completedLessons`.
- Produces: `isLessonUnlocked(lessonId: string): boolean` en `script.js`.

- [ ] **Step 1:** Implementar `isLessonUnlocked` con el índice de la lección en `availableLessons` y los índices de las completadas.
- [ ] **Step 2:** En `renderCourse`, las lecciones bloqueadas llevan `disabled`, clase `lesson-locked`, marcador «🔒» y `aria-label` «{título}, bloqueada: completa la lección anterior». La siguiente lección abierta sin completar lleva la clase `lesson-next`.
- [ ] **Step 3:** `startLesson` sale sin hacer nada si la lección está bloqueada.
- [ ] **Step 4: Verificar en navegador:** con progreso vacío solo la primera lección está activa; al completarla se abre la segunda; con `completedLessons` que contenga solo la quinta lección, de la primera a la sexta están abiertas.

### Task 5: Base de datos

**Files:**
- Create: `database/migrations/001_gamification.sql`, `scripts/build-seed-sql.js`, `database/tests/gamification.test.sql`
- Modify: `database/README.md`
- Test: `tests/seed-sql.test.js`

**Interfaces:**
- Produces (RPC, llamadas por la tarea 6):
  - `complete_lesson(p_lesson_id text, p_mistakes int default 0)` → una fila `(total_xp int, xp_gained int, streak int)`; errores `not_authenticated`, `invalid_lesson`
  - `touch_streak()` → una fila `(streak int)`; error `not_authenticated`
  - `update_profile(p_display_name text, p_tz text)` → `void`; errores `not_authenticated`, `invalid_name`, `invalid_tz`
  - Lectura directa: `profiles(display_name, tz, xp, streak_current, streak_longest, last_active_date)` y `learner_progress(lesson_id, completed_at)` de la persona con sesión
- Produces (script): `scripts/build-seed-sql.js` exporta `sqlLiteral(value): string` y `buildSeedFiles(normalized, maxBytes = 400_000): string[]`; ejecutado directamente escribe `database/seed/seed-content-NN.sql`.

- [ ] **Step 1: Prueba que falla** en `tests/seed-sql.test.js`:

```js
test("sqlLiteral escapa comillas y nulos", () => {
  assert.equal(sqlLiteral("l'amico"), "'l''amico'");
  assert.equal(sqlLiteral(null), "NULL");
  assert.equal(sqlLiteral({ a: "it's" }), `'{"a":"it''s"}'::jsonb`);
});
test("el seed cubre todas las lecciones en archivos pequeños", () => {
  const files = buildSeedFiles(require("../database/content.normalized.json"));
  const all = files.join("\n");
  assert.equal((all.match(/^\('course-[^']+', 'course-[^']+', /gm) || []).length >= 1340, true);
  assert.ok(files.every((sql) => Buffer.byteLength(sql) <= 450_000));
  assert.ok(files.every((sql) => sql.includes("ON CONFLICT (id) DO NOTHING")));
});
```

- [ ] **Step 2:** `node --test tests/` → falla.
- [ ] **Step 3:** Implementar `scripts/build-seed-sql.js`: inserta `courses`, `levels`, `units` y `lessons`, en ese orden, una fila por línea, con `ON CONFLICT (id) DO NOTHING`. Ejecutarlo y comprobar que `node --test tests/` pasa.
- [ ] **Step 4:** Escribir `database/migrations/001_gamification.sql`: tabla `profiles` y clave foránea de `learner_progress` según la especificación; RLS activado en todas las tablas, con `select` propio en `profiles` y `learner_progress` y `select` público en las de contenido; trigger `on_auth_user_created`; las tres funciones con `revoke execute ... from public, anon` y `grant execute ... to authenticated`. `complete_lesson` es exactamente:

```sql
create or replace function public.complete_lesson(p_lesson_id text, p_mistakes int default 0)
returns table (total_xp int, xp_gained int, streak int)
language plpgsql security definer set search_path = public as $$
declare
  v_uid uuid := auth.uid();
  v_today date; v_last date; v_streak int; v_gain int := 0;
begin
  if v_uid is null then raise exception 'not_authenticated'; end if;
  if not exists (select 1 from lessons where id = p_lesson_id) then
    raise exception 'invalid_lesson';
  end if;
  select (now() at time zone p.tz)::date, p.last_active_date, p.streak_current
    into v_today, v_last, v_streak
    from profiles p where p.user_id = v_uid for update;
  insert into learner_progress (user_id, lesson_id, completed_at)
  values (v_uid, p_lesson_id, now())
  on conflict (user_id, lesson_id) do update
    set completed_at = now(), updated_at = now()
    where learner_progress.completed_at is null;
  if found then
    v_gain := 10 + case when coalesce(p_mistakes, 0) <= 0 then 5 else 0 end;
  end if;
  v_streak := case
    when v_last >= v_today then v_streak
    when v_last = v_today - 1 then v_streak + 1
    else 1 end;
  return query
  update profiles p set
    xp = p.xp + v_gain, streak_current = v_streak,
    streak_longest = greatest(p.streak_longest, v_streak), last_active_date = v_today
  where p.user_id = v_uid
  returning p.xp, v_gain, p.streak_current;
end $$;
```

  `touch_streak` aplica el mismo cálculo de racha sin tocar `xp` ni `learner_progress`.
- [ ] **Step 5:** Escribir `database/tests/gamification.test.sql`: dentro de `begin … rollback`, crea una persona de prueba, adopta su identidad (`set local role authenticated` y `request.jwt.claims`) y comprueba con `assert` de PL/pgSQL que: la primera llamada con 0 errores da 15 XP y racha 1; la segunda llamada a la misma lección da 0 XP y el total sigue en 15; con `last_active_date` de ayer la racha sube; con una fecha de hace tres días vuelve a 1; con una fecha futura se conserva; `invalid_lesson` salta con un identificador inexistente; un `update profiles set xp = 9999` directo afecta a 0 filas.
- [ ] **Step 6:** Actualizar `database/README.md` con el orden de ejecución: `schema.sql`, archivos de `seed/`, `migrations/001_gamification.sql`, y cómo lanzar la prueba SQL.
- [ ] **Step 7 (lo ejecuta el dueño del proyecto):** aplicar esos archivos en el SQL Editor de Supabase y ejecutar `gamification.test.sql`; resultado esperado: termina sin error de `assert`.

### Task 6: Cliente de API y cola de sincronización

**Files:**
- Create: `api.js`, `config.js`, `vendor/supabase.js` (supabase-js 2, compilación UMD, versión fijada y anotada en un comentario de `config.js`)
- Modify: `index.html`, `sw.js`
- Test: `tests/api.test.js`

**Interfaces:**
- Consumes: RPC de la tarea 5; global `supabase` de `vendor/supabase.js`; `window.APP_CONFIG = { SUPABASE_URL, SUPABASE_ANON_KEY }` de `config.js`.
- Produces (`window.Api` y `module.exports`):
  - `remoteLessonId({ language, level }, unitId: string, lessonId: string): string`
  - `errorCode(error: unknown): "not_authenticated" | "invalid_lesson" | "invalid_name" | "invalid_tz" | "network" | "generic"`
  - `userMessage(code): string` (tabla fija en español; `generic` → «Algo salió mal. Inténtalo de nuevo.»)
  - `isValidEmail(value: string): boolean`, `isValidDisplayName(value: string): boolean` (misma regla que el `check`: 2 a 30 letras, números, espacio, guion o guion bajo)
  - `createSyncQueue({ send(item): Promise<unknown>, load(): Item[], save(items: Item[]): void }): { enqueue(item): void, flush(): Promise<{ sent: number, remaining: number }> }`, con `Item = { id: string, mistakes: number }`
  - `isEnabled(): boolean` (falso si falta la clave o el global `supabase`)
  - `getUser(): Promise<{ id, email } | null>`, `onAuthChange(callback): void`
  - `signIn(email): Promise<void>` (enlace mágico con `emailRedirectTo` = origen + ruta actual), `signOut(): Promise<void>`
  - `completeLesson(remoteId, mistakes): Promise<{ totalXp, xpGained, streak }>`, `touchStreak(): Promise<{ streak }>`
  - `fetchProfile(): Promise<{ displayName, xp, streak, lastActiveDate } | null>`, `updateProfile(displayName, tz): Promise<void>`
  - Las funciones de red rechazan con `Error` cuyo `message` es un código de `errorCode`; el error original va a `console.error`.

- [ ] **Step 1: Pruebas que fallan** en `tests/api.test.js`:

```js
test("identificador remoto", () => {
  assert.equal(Api.remoteLessonId({ language: "it", level: "A1" }, "saludos", "saludos-1"),
    "course-it-es-a1-saludos-saludos-1");
});
test("códigos y mensajes de error", () => {
  assert.equal(Api.errorCode({ message: "invalid_lesson" }), "invalid_lesson");
  assert.equal(Api.errorCode({ message: 'relation "profiles" does not exist' }), "generic");
  assert.equal(Api.errorCode(new TypeError("Failed to fetch")), "network");
  assert.equal(Api.userMessage("generic"), "Algo salió mal. Inténtalo de nuevo.");
  assert.ok(!Api.userMessage("generic").includes("profiles"));
});
test("validación de entradas", () => {
  assert.deepEqual(["a@b.co", "a@b", "", " a@b.co"].map(Api.isValidEmail), [true, false, false, false]);
  assert.deepEqual(["Ana", "A", "x".repeat(31), "<b>hola</b>", "José_2"].map(Api.isValidDisplayName),
    [true, false, false, false, true]);
});
test("la cola no duplica, conserva lo pendiente si falla la red y descarta lecciones inválidas", async () => {
  let stored = [];
  const sent = [];
  let failAt = "b";
  const queue = Api.createSyncQueue({
    load: () => stored, save: (items) => { stored = items; },
    send: async (item) => {
      if (item.id === failAt) throw new Error("network");
      if (item.id === "bad") throw new Error("invalid_lesson");
      sent.push(item.id);
    },
  });
  ["a", "a", "bad", "b", "c"].forEach((id) => queue.enqueue({ id, mistakes: 0 }));
  assert.equal(stored.length, 4);
  assert.deepEqual(await queue.flush(), { sent: 1, remaining: 2 });
  assert.deepEqual(stored.map((item) => item.id), ["b", "c"]);
  failAt = "";
  assert.deepEqual(await queue.flush(), { sent: 2, remaining: 0 });
  assert.deepEqual(sent, ["a", "b", "c"]);
});
```

- [ ] **Step 2:** `node --test tests/` → falla.
- [ ] **Step 3:** Implementar `api.js`. `flush` envía en orden, se detiene en el primer error `network` o `not_authenticated`, descarta los `invalid_lesson` y guarda la cola tras cada envío. El cliente Supabase se crea de forma perezosa en la primera llamada de red.
- [ ] **Step 4:** `node --test tests/` → todo en verde.
- [ ] **Step 5:** Crear `config.js` con la URL del proyecto y `SUPABASE_ANON_KEY: ""`; copiar supabase-js a `vendor/supabase.js`; cargar `vendor/supabase.js`, `config.js` y `api.js` antes de `script.js`; añadirlos a `APP_ASSETS` y subir `CACHE_NAME` a `idiomas-app-v25`.
- [ ] **Step 6: Verificar en navegador** con la clave vacía: la app carga, `Api.isEnabled()` devuelve `false` y la consola no muestra errores.

### Task 7: Acceso y sincronización en la interfaz

**Files:**
- Modify: `script.js`, `index.html` (botón de cuenta en la cabecera y `<dialog id="authDialog">`), `style.css`

**Interfaces:**
- Consumes: todo `Api` de la tarea 6; `game`, `saveGame`, `renderHud`, `finishLesson`, `finishReview` de la tarea 3.
- Produces (en `script.js`):
  - `storageKeyFor(languageId: string): string` (extraída de `setCurriculum`, `script.js:203-208`, sin cambiar las claves resultantes)
  - `collectLocalCompletions(): { id: string, mistakes: number }[]` (recorre todos los cursos de `curricula` y devuelve identificadores remotos; `mistakes: 1` para no regalar el bono)
  - `syncNow(): Promise<void>`

- [ ] **Step 1:** Añadir a la cabecera `#accountButton` (oculto si `!Api.isEnabled()`): «Guardar mi progreso» sin sesión, nombre o correo con sesión. `#authDialog` contiene, sin sesión, el campo de correo, el botón «Enviarme un enlace» y un estado con `aria-live`; con sesión, el campo de nombre, «Guardar» y «Salir».
- [ ] **Step 2:** Validar el correo con `Api.isValidEmail` y el nombre con `Api.isValidDisplayName` antes de llamar; los mensajes de error salen de `Api.userMessage`. Al guardar el nombre se envía también `Intl.DateTimeFormat().resolvedOptions().timeZone`.
- [ ] **Step 3:** Implementar `syncNow`: si hay sesión, la primera vez para esa persona (`game.syncedUserId !== user.id`) encola `collectLocalCompletions()` y actualiza la zona horaria; vacía la cola; lee `fetchProfile()` y sustituye `game.xp`, `game.streak` y `game.lastActiveDate`; guarda y llama a `renderHud()`. Dos llamadas simultáneas comparten la misma promesa. Se llama en el arranque, en `Api.onAuthChange` y en el evento `online`.
- [ ] **Step 4:** En `finishLesson`: con sesión, intentar `Api.completeLesson` y mostrar su resultado; si rechaza con `network`, usar el cálculo local y encolar; sin sesión, solo cálculo local. En `finishReview`: con sesión, `Api.touchStreak()` sin bloquear la vuelta al curso.
- [ ] **Step 5:** «Salir» llama a `Api.signOut()`, restablece `game` a su estado vacío y conserva el progreso por curso.
- [ ] **Step 6 (necesita la clave `anon` y las tablas de la tarea 5): verificar en navegador:** el enlace mágico inicia sesión; las lecciones hechas como invitado aparecen en `learner_progress`; el XP de la cabecera coincide con `profiles.xp`; con la red cortada en DevTools una lección se completa, queda en `pending` y se envía al volver la conexión; repetir la sincronización no cambia el XP.

### Task 8: Endurecimiento

**Files:**
- Modify: `index.html` (CSP), `script.js:283` (`renderLanguages`), `sw.js`

- [ ] **Step 1:** Reescribir `renderLanguages` creando los tres `span` con `createElement` y `textContent`. Comprobar: `grep -n "innerHTML" *.js` no devuelve nada.
- [ ] **Step 2:** Añadir a `index.html` la etiqueta `meta` de CSP con los valores exactos de la especificación y `connect-src 'self' https://ggcmeakozqbaqjnogpnu.supabase.co`. Comprobar antes que no hay atributos `style=""` ni bloques `<script>` o `<style>` en línea: `grep -nE "style=|<style|<script>" index.html` no devuelve nada.
- [ ] **Step 3:** Subir `CACHE_NAME` a `idiomas-app-v26` y confirmar que `APP_ASSETS` incluye `gamification.js`, `effects.js`, `api.js`, `config.js` y `vendor/supabase.js`.
- [ ] **Step 4: Verificación final:** `node --test tests/` en verde; en navegador, recorrido completo (elegir idioma, lección con error y acierto, pantalla final, bloqueo, acceso, sincronización) sin avisos de CSP ni errores en consola; con DevTools en «Offline», tras recargar, la app abre y permite completar una lección.

---

## Preparación a cargo del dueño del proyecto

1. Pasar la clave `anon` del proyecto (Settings → API) para `config.js`.
2. En Authentication → URL Configuration, añadir la URL donde se publica la app y `http://localhost:8080` a las URL de redirección.
3. Ejecutar en el SQL Editor los archivos de la tarea 5, en el orden indicado en `database/README.md`.

Las tareas 1 a 4 no dependen de nada de esto.
