#!/usr/bin/env bash
# Regenera las imágenes de profile/assets a partir de los HTML de esta carpeta.
# Requiere Google Chrome (o Chromium: exporta CHROME con la ruta del binario).
set -euo pipefail

cd "$(dirname "$0")"
CHROME="${CHROME:-/Applications/Google Chrome.app/Contents/MacOS/Google Chrome}"
OUT="$(cd ../profile/assets && pwd)"

shot() { # shot <página[?query]> <ancho> <alto> <salida.png>
  "$CHROME" --headless=new --disable-gpu --hide-scrollbars \
    --force-device-scale-factor=2 --default-background-color=00000000 \
    --virtual-time-budget=3000 --window-size="$2,$3" \
    --screenshot="$OUT/$4" "file://$PWD/$1" 2>/dev/null
  echo "→ profile/assets/$4"
}

shot "banner.html"                1280 400 banner.png
shot "plataforma.html"            1000 364 plataforma-light.png
shot "plataforma.html?theme=dark" 1000 364 plataforma-dark.png

# Opcional: pasar las imágenes por un optimizador de PNG (oxipng, pngquant…) antes de subirlas.
