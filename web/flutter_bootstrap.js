{{flutter_js}}
{{flutter_build_config}}

// Ohne serviceWorkerSettings: Flutters eigener Service Worker ist nur noch ein
// Stub, der sich selbst abmeldet. Offline-Cache übernimmt sw.js (siehe index.html).
_flutter.loader.load();
