#!/usr/bin/env bash
# Rellena el responsable y el correo de contacto en las páginas legales.
# Uso: bash scripts/set-contact.sh "Nombre Apellido" correo@dominio.com
set -euo pipefail
cd "$(dirname "$0")/.."
[ $# -eq 2 ] || { echo "Uso: bash scripts/set-contact.sh \"Nombre Apellido\" correo@dominio.com" >&2; exit 1; }
name="$1"; mail="$2"
case "$mail" in *@*.*) ;; *) echo "El correo no parece válido: $mail" >&2; exit 1;; esac
python3 -I - "$name" "$mail" <<'PY'
import sys, html
name, mail = html.escape(sys.argv[1]), html.escape(sys.argv[2])
for page in ("privacidad/index.html", "terminos/index.html"):
    text = open(page, encoding="utf-8").read()
    open(page, "w", encoding="utf-8").write(text.replace("[[RESPONSABLE]]", name).replace("[[CORREO]]", mail))
PY
echo "Listo: datos de contacto escritos en privacidad/ y terminos/."
