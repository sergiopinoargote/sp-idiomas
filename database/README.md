# Datos normalizados para SP Idiomas

## Contenido

`content.normalized.json` contiene los diez cursos, los niveles A1/A2/B1/B2/C1/C2, unidades,
lecciones, vocabulario, actividades, recursos y proyectos en arreglos separados.
Los IDs son estables para que el archivo se pueda volver a exportar e importar
sin cambiar las relaciones existentes.
La exportación actual reúne 10 cursos, 60 niveles, 430 unidades, 1.340
lecciones, 16.846 términos de vocabulario, 8.040 actividades, 240 recursos y
430 proyectos.

## Regenerar el archivo

Desde la raíz del proyecto:

```sh
node scripts/export-content-json.js
```

El exportador valida los recuentos generales y que cada evaluación de unidad
tenga entre 5 y 10 preguntas de selección múltiple.

## Crear las tablas

Ejecuta `schema.sql` en PostgreSQL o en el SQL Editor de Supabase. Luego importa
los arreglos del JSON respetando las dependencias:

1. `courses`
2. `levels`
3. `units`
4. `lessons`
5. `vocabularies`, `exercises`, `course_resources` y `projects`

Los campos JSON se conservan como `jsonb`; `answer` no se aplana para que las
opciones y las respuestas de cada tipo de actividad mantengan su estructura.

## Cuentas, XP y racha en Supabase

Ejecuta en el SQL Editor de Supabase, en este orden:

1. `schema.sql`
2. Los archivos de `seed/` en orden numérico (`seed-content-01.sql`, `02`, `03`). Cargan
   cursos, niveles, unidades y lecciones; se pueden repetir sin duplicar filas.
3. `migrations/001_gamification.sql`
4. `tests/gamification.test.sql` (opcional, recomendado). Termina con la fila
   «Todas las pruebas de gamificación pasaron» y hace `ROLLBACK`, así que no deja datos.

Para regenerar los archivos de `seed/` tras cambiar el contenido:

```sh
node scripts/export-content-json.js
node scripts/build-seed-sql.js
```

Qué hace la migración:

- Crea `profiles` (XP, racha, zona horaria, nombre) y lo rellena al registrarse cada persona.
- Vincula `learner_progress.user_id` con `auth.users(id)`.
- Activa Row Level Security en todas las tablas. Cada persona solo puede leer su perfil y su
  progreso; el contenido es de lectura pública; el cliente no puede escribir en ninguna tabla.
- Toda escritura pasa por tres funciones: `complete_lesson` (XP y racha, una sola vez por
  lección), `touch_streak` (racha sin XP) y `update_profile` (nombre y zona horaria validados).

La aplicación solo necesita la URL del proyecto y la clave `anon`, que van en `config.js`.
La clave `service_role` no debe copiarse nunca al repositorio ni al navegador.

El exportador no conecta con servicios externos y no sube ni sincroniza datos de
estudiantes.
