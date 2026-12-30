#!/usr/bin/env bash
set -euo pipefail

if [[ $# -lt 2 ]]; then
  echo "Usage: scripts/render.sh input.html output.png" >&2
  exit 1
fi

HTML=$(python3 -c 'import os,sys; print(os.path.abspath(sys.argv[1]))' "$1")
OUT=$(python3 -c 'import os,sys; print(os.path.abspath(sys.argv[1]))' "$2")
RAW="${OUT%.png}.raw.png"
ROOT=$(cd "$(dirname "$0")/.." && pwd)

CHROME=""
for candidate in \
  "/Applications/Google Chrome.app/Contents/MacOS/Google Chrome" \
  "/Applications/Chromium.app/Contents/MacOS/Chromium" \
  "$(command -v google-chrome || true)" \
  "$(command -v chromium || true)" \
  "$(command -v chromium-browser || true)"
do
  if [[ -n "$candidate" && -x "$candidate" ]]; then
    CHROME="$candidate"
    break
  fi
done

if [[ -z "$CHROME" ]]; then
  echo "Chrome/Chromium not found" >&2
  exit 1
fi

"$CHROME" \
  --headless=new \
  --disable-gpu \
  --hide-scrollbars \
  --window-size=1080,22000 \
  --screenshot="$RAW" \
  "file://$HTML"

python3 "$ROOT/scripts/trim_png.py" "$RAW" "$OUT"
rm -f "$RAW"
echo "Wrote $OUT"
