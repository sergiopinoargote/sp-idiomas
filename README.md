<p align="center">
  <img src="logo-sp-idiomas-192.png" alt="Logo de SP Idiomas" width="96">
</p>

<h1 align="center">SP Idiomas</h1>

<p align="center">
  App web para aprender idiomas con lecciones cortas, audio y gamificación.<br>
  <strong><a href="https://sergiopinoargote.github.io/sp-idiomas/">Ver la app en vivo →</a></strong>
</p>

<p align="center">
  <img src="docs/screenshots/inicio.png" alt="Pantalla de inicio: elección de idioma" width="260">
  <img src="docs/screenshots/curso.png" alt="Pantalla del curso con unidades y lecciones" width="260">
  <img src="docs/screenshots/leccion.png" alt="Lección: escucha y relaciona" width="260">
</p>

## Qué hace

- **10 idiomas:** inglés, español, portugués, francés, italiano, alemán, mandarín, japonés, árabe e hindi.
- **Cursos del A1 al C2:** 60 niveles, 1.340 lecciones y casi 17.000 palabras de vocabulario.
- **Lecciones cortas** de unos 7 minutos, con actividades de escuchar, relacionar y practicar.
- **Audio con voces naturales**: pronuncia cada palabra con la síntesis de voz del navegador.
- **Gamificación:** puntos de experiencia (XP), niveles, racha diaria, combos y lecciones que se desbloquean.
- **Funciona sin conexión** gracias a un service worker.
- **Cuenta opcional sin contraseña:** el usuario entra con un enlace mágico por email y su progreso se sincroniza entre dispositivos.

## Tecnologías

| Parte | Tecnología |
|---|---|
| Frontend | HTML, CSS y JavaScript sin frameworks |
| Animaciones | GSAP y ScrollTrigger |
| Backend | Supabase (PostgreSQL, Auth, Row Level Security y funciones RPC) |
| Pruebas | `node:test` de Node.js |
| Publicación | GitHub Pages |

## Cómo funciona el login

La app no usa contraseñas. El usuario escribe su email y Supabase le envía un enlace de acceso (`signInWithOtp`). Al abrirlo se crea la sesión y el progreso guardado en el dispositivo se sincroniza con la base de datos.

<p align="center">
  <img src="docs/diagramas/login.png" alt="Diagrama de flujo del login: email, validación, enlace mágico de Supabase, sesión y sincronización" width="520">
</p>

Diagrama interactivo en [`docs/diagramas/login.html`](docs/diagramas/login.html).

## Ejecutarla en local

```bash
git clone https://github.com/sergiopinoargote/sp-idiomas.git
cd sp-idiomas
```

Abre `index.html` con un servidor local, por ejemplo **Live Server** en VS Code o:

```bash
npx serve .
```

Para que funcionen las cuentas, pon la URL y la clave pública (`anon`) de tu proyecto de Supabase en `config.js`, y aplica `database/schema.sql` y las migraciones de `database/migrations/`.

## Pruebas

54 pruebas automáticas de la lógica (API, gamificación, audio, interfaz y datos):

```bash
node --test tests/*.test.js
```

## Estructura

```
index.html        Página principal
style.css         Estilos (tema oscuro "Lima eléctrica")
script.js         Lógica de la interfaz
api.js            Conexión con Supabase
gamification.js   XP, niveles y racha
speech.js         Audio y voces
curriculum-*.js   Contenido de los cursos
database/         Esquema SQL, migraciones y datos
tests/            Pruebas automáticas
```

## Autor

**Sergio Pinoargote**, desarrollador Full Stack en formación y profesor de idiomas durante 14 años.

- GitHub: [@sergiopinoargote](https://github.com/sergiopinoargote)
- LinkedIn: [Sergio Adrian Pinoargote Macias](https://www.linkedin.com/in/sergio-adrian-pinoargote-macias-14049a451)
