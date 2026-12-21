// Offline-Cache der PWA. tool/finalize_web_build.sh ersetzt VERSION und PRECACHE
// nach `flutter build web`; neue Builds bekommen so einen neuen Cache.
const VERSION = 'dev';
const PRECACHE = [];

const CACHE = `lgm-${VERSION}`;
const FONT_CACHE = 'lgm-fonts';

self.addEventListener('install', (event) => {
  event.waitUntil(
    caches.open(CACHE)
      .then((cache) => cache.addAll(PRECACHE.map((p) => new Request(p, { cache: 'reload' })))),
  );
});

// Kein skipWaiting() bei der Installation: Eine neue Version wartet, bis der
// Update-Hinweis in index.html angetippt wird (oder alle Tabs geschlossen sind).
self.addEventListener('message', (event) => {
  if (event.data === 'skipWaiting') self.skipWaiting();
});

self.addEventListener('activate', (event) => {
  event.waitUntil(
    caches.keys()
      .then((keys) => Promise.all(
        keys.filter((k) => k !== CACHE && k !== FONT_CACHE).map((k) => caches.delete(k)),
      ))
      .then(() => self.clients.claim()),
  );
});

self.addEventListener('fetch', (event) => {
  const req = event.request;
  if (req.method !== 'GET') return;
  const url = new URL(req.url);

  // Fallback-Schriften (Noto) lädt Flutter von fonts.gstatic.com.
  if (url.origin === 'https://fonts.gstatic.com') {
    event.respondWith(cacheFirst(FONT_CACHE, req));
    return;
  }
  if (url.origin !== self.location.origin) return;

  // Seitenaufruf: online die aktuelle index.html, offline aus dem Cache.
  if (req.mode === 'navigate') {
    event.respondWith(
      fetch(req)
        .then((res) => {
          if (res.ok) caches.open(CACHE).then((c) => c.put('./', res.clone()));
          return res;
        })
        .catch(() => caches.match('./', { cacheName: CACHE })),
    );
    return;
  }

  // version.json immer frisch (Update-Prüfung), Rest cache-first.
  if (url.pathname.endsWith('/version.json')) return;
  event.respondWith(cacheFirst(CACHE, req));
});

async function cacheFirst(cacheName, req) {
  const cache = await caches.open(cacheName);
  const hit = await cache.match(req, { ignoreSearch: true });
  if (hit) return hit;
  const res = await fetch(req);
  if (res.ok || res.type === 'opaque') cache.put(req, res.clone());
  return res;
}
