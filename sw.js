// Neustart 66 – Offline-Speicher. Bei Änderungen an der App die Versionsnummer erhöhen.
const C = 'neustart66-v12';
const CORE = ['./', './index.html', './manifest.webmanifest', './zxing.min.js',
  './icons/icon-192.png', './icons/icon-512.png', './icons/apple-touch-icon.png'];

self.addEventListener('install', e => {
  e.waitUntil(caches.open(C).then(c => c.addAll(CORE)).then(() => self.skipWaiting()));
});
self.addEventListener('activate', e => {
  e.waitUntil(caches.keys()
    .then(ks => Promise.all(ks.filter(k => k !== C).map(k => caches.delete(k))))
    .then(() => self.clients.claim()));
});
const keep = (req, res) => { if (res && res.ok) { const cp = res.clone(); caches.open(C).then(c => c.put(req, cp)); } return res; };
self.addEventListener('fetch', e => {
  const req = e.request; if (req.method !== 'GET') return;
  const u = new URL(req.url);
  if (u.hostname.endsWith('openfoodfacts.org')) return; // Datenbank immer live
  if (req.mode === 'navigate') { // zuerst Netz (für Updates), sonst gespeicherte Version
    e.respondWith(fetch(req).then(r => keep('./index.html', r)).catch(() => caches.match('./index.html')));
    return;
  }
  if (u.origin === location.origin || u.hostname.startsWith('fonts.g')) {
    e.respondWith(caches.match(req).then(r => r || fetch(req).then(r2 => keep(req, r2))));
  }
});
