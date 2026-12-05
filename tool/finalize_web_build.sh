#!/usr/bin/env bash
# Nach `flutter build web`: trägt Build-Version und Precache-Liste in build/web/sw.js ein.
set -euo pipefail
cd "$(dirname "$0")/../build/web"

# Vorab gecacht: alles außer Debug-Symbolen und den CanvasKit-Varianten, die
# dart2js-Builds nicht oder nur in Chromium brauchen (die cached sw.js bei Bedarf).
mapfile -t files < <(find . -type f \
  ! -name '*.symbols' ! -name '*.map' ! -name 'sw.js' ! -name 'version.json' \
  ! -name 'flutter_service_worker.js' ! -name '.*' \
  ! -path './canvaskit/chromium/*' ! -path './canvaskit/skwasm*' \
  ! -path './canvaskit/wimp*' ! -path './canvaskit/webparagraph/*' \
  | sed 's#^\./##' | LC_ALL=C sort)

version=$(cat "${files[@]}" | sha256sum | cut -c1-16)
list=$(printf "  '%s',\n" './' "${files[@]}")

python3 - "$version" "$list" <<'PY'
import sys
version, entries = sys.argv[1], sys.argv[2]
s = open('sw.js').read()
s = s.replace("const VERSION = 'dev';", f"const VERSION = '{version}';", 1)
s = s.replace("const PRECACHE = [];", "const PRECACHE = [\n" + entries + "];", 1)
open('sw.js', 'w').write(s)
PY
echo "sw.js: Version $version, ${#files[@]} Dateien vorab gecacht"
