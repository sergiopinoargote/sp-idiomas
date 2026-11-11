# SP Idiomas: gamificación y seguridad — diseño

Fecha: 2026-11-11 · Estado: pendiente de revisión

## Objetivo

Convertir la PWA actual (estática, sin cuentas, progreso en `localStorage`) en una app
gamificada al estilo de las apps de lecciones cortas, con racha, XP y niveles guardados en
servidor, sin perder el modo invitado ni el funcionamiento sin conexión.

Éxito significa:

- Una persona con cuenta ve la misma racha, XP y lecciones completadas en cualquier dispositivo.
- Nadie puede aumentar su XP o su racha escribiendo directamente en la base de datos.
- Una persona sin cuenta usa la app igual que hoy y además ve XP, nivel y animaciones locales.
- Ningún error muestra en pantalla mensajes internos de la base de datos o del sistema.

## Fuera de alcance

- Ligas, amigos, tablas de clasificación, notificaciones push, compras, vidas o corazones.
- Verificar en servidor que cada respuesta fue correcta: las respuestas están en los
  `curriculum-*.js` públicos, así que no es posible. Se limita el daño con XP fijo por lección,
  otorgado una sola vez y calculado en servidor.
- Servir el contenido de los cursos desde la base de datos. Los `curriculum-*.js` siguen
  siendo la fuente que usa la app.

## Arquitectura

```
PWA estática (HTML + JS sin framework, service worker)
   │  supabase-js, copiado en vendor/ para que el service worker lo guarde en caché
   ▼
Supabase Auth  (enlace mágico por correo; JWT de 1 h con refresh rotativo)
   ▼
Postgres + RLS ── RPC complete_lesson()   única vía de escritura de XP, racha y progreso
               └─ RPC update_profile()    única vía de escritura de nombre y zona horaria
```

No hay servidor propio. El cliente solo tiene permiso de lectura sobre sus filas; toda
escritura pasa por funciones `security definer` que validan sus entradas.

## Archivos

| Archivo | Cambio | Responsabilidad |
|---|---|---|
| `gamification.js` | nuevo | Fórmulas puras: nivel a partir de XP, XP por lección, cálculo de racha local, desbloqueo. Sin DOM ni red. |
| `effects.js` | nuevo | Animaciones y micro-interacciones: `playFx`, `countUp`, vibración, tono breve opcional. |
| `api.js` | nuevo | Cliente Supabase, sesión, llamadas RPC, traducción de errores, cola de sincronización. |
| `config.js` | nuevo | `SUPABASE_URL` y `SUPABASE_ANON_KEY`. Si están vacíos, la app funciona solo en modo invitado. |
| `vendor/supabase.js` | nuevo | Copia local de supabase-js (versión fijada). |
| `script.js` | modificar | Engancha aciertos, errores y fin de lección; pinta cabecera, bloqueo de lecciones y pantalla final. |
| `index.html` | modificar | Cabecera con racha y XP, pantalla de fin de lección, diálogo de acceso, CSP, nuevos scripts. |
| `style.css` | modificar | Estilos y `@keyframes` de lo anterior. |
| `sw.js` | modificar | Añade los archivos nuevos a `APP_ASSETS` y sube `CACHE_NAME`. |
| `database/migrations/001_gamification.sql` | nuevo | `profiles`, clave foránea, RLS, RPC, trigger de alta. |
| `scripts/build-seed-sql.js` | nuevo | Genera `database/seed-content.sql` con cursos, niveles, unidades y lecciones desde `content.normalized.json`. |
| `tests/*.test.js` | nuevo | Pruebas con `node --test` para `gamification.js` y la cola de `api.js`. |

## Reglas de juego

- **XP por lección:** 10, más 5 si se terminó sin errores. Solo la primera vez que se completa.
- **Repaso de errores:** no da XP, pero sí cuenta para mantener la racha.
- **Nivel:** `nivel = floor(sqrt(xp / 50)) + 1`. Umbrales: 0, 50, 200, 450, 800…
- **Racha:** sube 1 si la última actividad fue ayer, se mantiene si fue hoy, vuelve a 1 en
  cualquier otro caso. «Hoy» se calcula en la zona horaria guardada en el perfil.
- **Desbloqueo:** dentro de un curso están abiertas todas las lecciones hasta la siguiente a la
  más avanzada que se haya completado; la primera siempre está abierta. Así nadie con progreso
  anterior pierde acceso a lo que ya tenía.
  Hoy todas están abiertas, así que esto cambia el comportamiento actual. Es una regla de
  interfaz, no de seguridad: el contenido es público.
- **Combo:** contador de aciertos seguidos dentro de la lección, solo visual.

## Base de datos

Identificador de lección: el servidor usa el formato del exportador,
`course-{idioma}-es-{nivel en minúsculas}-{unidad}-{lección}`
(ejemplo: `course-it-es-a1-saludos-saludos-1`). `api.js` construye ese identificador a partir
de `curriculum.metadata` y de la unidad y lección locales.

Requisito previo: `schema.sql` aplicado y `seed-content.sql` cargado, porque
`learner_progress.lesson_id` referencia `lessons(id)`.

`profiles`: `user_id` (PK, FK a `auth.users`), `display_name` (2 a 30 letras, números,
espacio, guion o guion bajo), `tz` (por defecto `UTC`), `xp`, `streak_current`,
`streak_longest`, `last_active_date`.

`learner_progress`: se añade la clave foránea `user_id → auth.users(id)`.

RLS:

- `profiles` y `learner_progress`: solo `select` de las filas propias. Sin políticas de
  `insert`, `update` ni `delete`.
- Tablas de contenido: RLS activado con `select` público.

Funciones (todas `security definer`, `search_path = public`, ejecutables solo por
`authenticated`, sin SQL dinámico):

- `complete_lesson(p_lesson_id text, p_mistakes int)` → `total_xp`, `xp_gained`, `streak`.
  Falla con `not_authenticated` o `invalid_lesson`. Bloquea la fila del perfil, registra la
  lección de forma idempotente, calcula XP y racha, y devuelve el estado nuevo.
- `touch_streak()` → `streak`. Registra actividad del día sin dar XP (repaso de errores).
- `update_profile(p_display_name text, p_tz text)`. Valida el nombre con la misma expresión
  que el `check` y la zona contra `pg_timezone_names`. Falla con `invalid_name` o `invalid_tz`.
- Trigger `on_auth_user_created`: crea la fila de `profiles`.

## Cliente

**Estado local.** Se añade una clave global `idiomas-sp-game-v1` con
`{ xp, streak, lastActiveDate, pending: [] }`. El progreso por curso conserva su formato y
sus claves actuales.

**Fin de lección.** `continueLesson()` deja de volver directamente al curso: guarda la lección
como hoy, calcula el resultado y muestra la pantalla final (XP ganado con conteo animado,
racha, barra hacia el siguiente nivel, botón «Continuar»).

- Con sesión y red: llama a `complete_lesson` y muestra lo que devuelve el servidor.
- Sin sesión o sin red: calcula el resultado con `gamification.js` y lo guarda en local. Con
  sesión, además añade la lección a `pending`.

**Sincronización.** Al iniciar sesión y en cada evento `online`, se envían una a una las
lecciones de `pending` y, la primera vez, todas las lecciones completadas en local. Cada envío
correcto se quita de la cola. Como el RPC es idempotente, repetir un envío no duplica XP.
Tras sincronizar, el XP y la racha del servidor sustituyen a los locales. Limitación asumida:
una lección hecha sin conexión cuenta para la racha del día en que se sincroniza.

**Acceso.** Diálogo con campo de correo; Supabase envía un enlace mágico. La cabecera muestra
«Guardar mi progreso» sin sesión y el nombre con «Salir» con sesión. Cerrar sesión borra el
estado de juego local y la cola, pero no el progreso por curso del dispositivo.
El progreso del dispositivo pertenece a la primera cuenta que lo sincroniza: si después entra
una cuenta distinta, ese progreso local se borra antes de sincronizar para no subírselo a otra
persona (lo de la cuenta anterior sigue guardado en el servidor).

**Feedback inmediato.**

- Error: sacudida del área de respuesta, vibración corta, combo a cero.
- Acierto: rebote del mensaje y de la opción correcta, combo +1, tono breve si el sonido está
  activado (por defecto desactivado).
- Las animaciones respetan la regla `prefers-reduced-motion` que ya existe en `style.css`.

## Seguridad

- **XSS:** se sustituye el único `innerHTML` (`script.js:283`) por nodos DOM. Todo dato del
  servidor se pinta con `textContent`.
- **CSP** por etiqueta `meta`: `default-src 'self'`, `script-src 'self'`, `style-src 'self'`,
  `img-src 'self' data:`, `connect-src 'self' https://<proyecto>.supabase.co`,
  `object-src 'none'`, `base-uri 'self'`.
- **Inyección SQL:** supabase-js envía parámetros, y las funciones no construyen SQL.
- **Validación doble:** el cliente valida correo, nombre e identificador de lección antes de
  llamar; el servidor repite la validación con `check` y dentro de cada RPC.
- **Sesión:** la gestiona supabase-js (token en `localStorage`, refresh rotativo). La clave
  `anon` es pública por diseño; la clave `service_role` no aparece en el repositorio.
- **Rutas protegidas:** la protección real es RLS. En la interfaz, perfil y sincronización solo
  aparecen con sesión.

## Errores

Las funciones lanzan códigos cortos (`not_authenticated`, `invalid_lesson`, `invalid_name`,
`invalid_tz`). `api.js` los traduce con una tabla fija de mensajes en español; cualquier otro
error muestra «Algo salió mal. Inténtalo de nuevo.» y el detalle va solo a `console.error`.
Un fallo de red al terminar una lección nunca bloquea la pantalla final: se usa el cálculo
local y se encola el envío.

## Pruebas

- `node --test` sobre `gamification.js`: umbrales de nivel, XP con y sin errores, racha
  (mismo día, día siguiente, hueco, primera vez), desbloqueo.
- `node --test` sobre la cola de `api.js` con un cliente falso: reintento, idempotencia,
  vaciado tras éxito.
- SQL: guion `database/tests/gamification.test.sql` que se ejecuta en el SQL Editor y
  comprueba XP único por lección, racha y que un `update` directo a `profiles` es rechazado.
- Manual en navegador: lección completa como invitado, acceso, sincronización, modo sin
  conexión y recarga con el service worker nuevo.

## Fases

1. Gamificación local: `gamification.js`, `effects.js`, cabecera, pantalla final, bloqueo.
2. Base de datos: migración, generador de seed, pruebas SQL.
3. Acceso y sincronización: `api.js`, `config.js`, diálogo, cola.
4. Endurecimiento: CSP, limpieza de `innerHTML`, tabla de errores, caché del service worker.

La fase 1 no depende de Supabase. Las fases 2 y 3 necesitan un proyecto de Supabase con su
URL y su clave `anon`.
