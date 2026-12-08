// Kopiert die Web-App aus dem Repo-Hauptordner nach native/www (ohne Service Worker).
const fs = require('fs'), path = require('path');
const root = path.resolve(__dirname, '..', '..'), www = path.resolve(__dirname, '..', 'www');
fs.rmSync(www, { recursive: true, force: true });
fs.mkdirSync(path.join(www, 'icons'), { recursive: true });
for (const f of ['index.html', 'manifest.webmanifest', 'zxing.min.js', 'zxing-LICENSE.txt', 'anthropic-sdk.js', 'anthropic-sdk-LICENSE.txt']) {
  if (fs.existsSync(path.join(root, f))) fs.copyFileSync(path.join(root, f), path.join(www, f));
}
for (const f of fs.readdirSync(path.join(root, 'icons'))) fs.copyFileSync(path.join(root, 'icons', f), path.join(www, 'icons', f));
console.log('Web-App nach', www, 'kopiert');
