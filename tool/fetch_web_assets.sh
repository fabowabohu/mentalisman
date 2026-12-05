#!/usr/bin/env bash
# Lädt sqlite3.wasm und drift_worker.js passend zu den Versionen in pubspec.lock
# nach web/ (für drift im Browser). Vor `flutter run -d chrome` / `flutter build web` ausführen.
set -euo pipefail
cd "$(dirname "$0")/.."

version_of() {
  awk -v pkg="  $1:" '$0 == pkg {f=1; next} f && /^  [^ ]/ {exit} f && /^    version:/ {gsub(/"/, "", $2); print $2; exit}' pubspec.lock
}

SQLITE3=$(version_of sqlite3)
DRIFT=$(version_of drift)
[ -n "$SQLITE3" ] && [ -n "$DRIFT" ] || { echo "Versionen nicht in pubspec.lock gefunden" >&2; exit 1; }

curl -fsSL -o web/sqlite3.wasm \
  "https://github.com/simolus3/sqlite3.dart/releases/download/sqlite3-$SQLITE3/sqlite3.wasm"
curl -fsSL -o web/drift_worker.js \
  "https://github.com/simolus3/drift/releases/download/drift-$DRIFT/drift_worker.js"
echo "web/sqlite3.wasm ($SQLITE3), web/drift_worker.js ($DRIFT)"
