#!/usr/bin/env bash
# Genera dist/ con SOLO lo que debe publicarse. Nada de pruebas, documentación interna,
# scripts, base de datos, carpetas de herramientas ni claude-webkit.
# Uso: bash scripts/build-public.sh   y publica la carpeta dist/
set -euo pipefail

cd "$(dirname "$0")/.."
rm -rf dist
mkdir dist

cp index.html style.css manifest.json sw.js config.js api.js gamification.js \
   effects.js speech.js emoji.js mascot.js parallax.js ui-i18n.js script.js learning-resources.js \
   curriculum-*.js logo-sp-idiomas-192.png logo-sp-idiomas-512.png \
   _headers robots.txt dist/
mkdir dist/vendor dist/assets
cp -R privacidad terminos licencias dist/
cp vendor/supabase.js vendor/gsap.min.js vendor/ScrollTrigger.min.js dist/vendor/
cp -R assets/emoji assets/scenes assets/flags assets/mascot dist/assets/

# Comprobaciones: ninguna clave secreta en lo publicado (solo puede haber la clave pública "anon").
node -e '
const fs = require("fs"), path = require("path");
const files = [];
const walk = (dir) => fs.readdirSync(dir, { withFileTypes: true }).forEach((e) =>
  e.isDirectory() ? walk(path.join(dir, e.name)) : /\.(js|html|json|txt|sql)$/.test(e.name) && files.push(path.join(dir, e.name)));
walk("dist");
let bad = 0;
for (const file of files) {
  const text = fs.readFileSync(file, "utf8");
  for (const jwt of text.match(/eyJ[\w-]+\.eyJ[\w-]+\.[\w-]+/g) || []) {
    const role = JSON.parse(Buffer.from(jwt.split(".")[1], "base64url").toString()).role;
    if (role !== "anon") { console.error(`ERROR: clave con rol "${role}" en ${file}`); bad++; }
  }
  if (/sb_secret_[A-Za-z0-9_-]{20,}/.test(text)) { console.error(`ERROR: clave sb_secret_ en ${file}`); bad++; }
}
process.exit(bad ? 1 : 0);
' || { echo "No publiques: hay una clave secreta en dist/." >&2; exit 1; }
# Las páginas legales no pueden salir con huecos sin rellenar.
if grep -rn "\[\[" dist/privacidad dist/terminos dist/licencias dist/index.html >/dev/null 2>&1; then
  echo "ERROR: faltan datos en las páginas legales (aún hay [[RESPONSABLE]] o [[CORREO]]). Ejecuta: bash scripts/set-contact.sh \"Nombre\" correo@dominio" >&2
  exit 1
fi
for forbidden in claude-webkit tests docs database scripts muestras .claude .git .playwright-mcp .superpowers; do
  if [ -e "dist/$forbidden" ]; then echo "ERROR: dist/$forbidden no debe publicarse." >&2; exit 1; fi
done

echo "dist/ listo: $(find dist -type f | wc -l | tr -d ' ') archivos, $(du -sh dist | cut -f1)."
