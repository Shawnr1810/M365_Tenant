'use strict';
// Porte du relais CapCut : page tablette + accès de Claude au même navigateur.
const http = require('node:http');
const fs = require('node:fs');
const path = require('node:path');
const crypto = require('node:crypto');

const env = (nom, min) => {
  const v = process.env[nom] || '';
  if (v.length < min) { console.error(`${nom} manquant ou trop court (${min} caractères minimum)`); process.exit(1); }
  return v;
};
const DOMAINE = env('DOMAINE', 4);
const MOT_DE_PASSE = env('MOT_DE_PASSE', 12);
const CLE_CLAUDE = env('CLE_CLAUDE', 32);
const SECRET = env('SECRET_SESSION', 32);
const ORIGINE = process.env.ORIGINE || `https://${DOMAINE}`;
const ECRAN = { host: process.env.HOTE_NAVIGATEUR || 'navigateur', port: 3000 };
const PILOTE = { host: process.env.HOTE_NAVIGATEUR || 'navigateur', port: 8931 };
const DUREE = 30 * 24 * 3600;

const OUTILS = new Set(['browser_navigate', 'browser_navigate_back', 'browser_snapshot', 'browser_find',
  'browser_click', 'browser_hover', 'browser_type', 'browser_press_key', 'browser_fill_form',
  'browser_select_option', 'browser_handle_dialog', 'browser_tabs', 'browser_take_screenshot', 'browser_wait_for', 'browser_file_upload',
  ...(process.env.OUTILS_EN_PLUS || '').split(',').map((s) => s.trim()).filter(Boolean)]);

const ECHANGES = process.env.ECHANGES || '/echanges';
const NOM = /^[A-Za-z0-9][A-Za-z0-9 ._()-]{0,150}$/;
const IMAGE = /\.(png|jpe?g|webp)$/i;

// Au démarrage, l'humain a toujours la main.
let main = 'humain';
let derniereAction = null;
const appelsEnCours = new Set();

const egal = (a, b) => {
  const h = (s) => crypto.createHash('sha256').update(String(s)).digest();
  return crypto.timingSafeEqual(h(a), h(b));
};
const signer = (exp) => crypto.createHmac('sha256', SECRET).update(`${exp}.${MOT_DE_PASSE}`).digest('base64url');
const connecte = (req) => {
  const m = /(?:^|;\s*)relais=(\d+)\.([\w-]+)/.exec(req.headers.cookie || '');
  return !!m && Number(m[1]) > Date.now() / 1000 && egal(m[2], signer(m[1]));
};
const memeOrigine = (req) => req.headers.origin === ORIGINE;

// Limite globale : 10 mots de passe faux par quart d'heure.
let echecs = [];
const tropDEchecs = () => { echecs = echecs.filter((t) => Date.now() - t < 900000); return echecs.length >= 10; };

const repondre = (res, code, corps, entetes = {}) => {
  const json = typeof corps === 'object';
  res.writeHead(code, { 'Content-Type': json ? 'application/json; charset=utf-8' : 'text/plain; charset=utf-8',
    'Cache-Control': 'no-store', ...entetes });
  res.end(json ? JSON.stringify(corps) : corps);
};
const lireCorps = (req, max) => new Promise((ok, non) => {
  const morceaux = []; let n = 0;
  req.on('data', (c) => { n += c.length; if (n > max) { non(new Error('trop gros')); req.destroy(); } else morceaux.push(c); });
  req.on('end', () => ok(Buffer.concat(morceaux)));
  req.on('error', non);
});

const TYPES = { '.html': 'text/html; charset=utf-8', '.css': 'text/css; charset=utf-8', '.js': 'text/javascript; charset=utf-8',
  '.webmanifest': 'application/manifest+json', '.png': 'image/png' };
const PUBLICS = { '/connexion': 'connexion.html', '/style.css': 'style.css', '/connexion.js': 'connexion.js',
  '/app.webmanifest': 'app.webmanifest', '/icone-192.png': 'icone-192.png', '/icone-512.png': 'icone-512.png' };
const PRIVES = { '/': 'index.html', '/relais.js': 'relais.js' };
const fichier = (res, nom) => {
  res.writeHead(200, { 'Content-Type': TYPES[path.extname(nom)], 'Cache-Control': 'no-cache',
    'X-Content-Type-Options': 'nosniff', 'X-Robots-Tag': 'noindex', 'Referrer-Policy': 'same-origin',
    'Content-Security-Policy': "default-src 'self'; frame-ancestors 'none'; base-uri 'none'; form-action 'self'" });
  fs.createReadStream(path.join(__dirname, 'public', nom)).pipe(res);
};

function relayer(req, res, cible, entetes, corps, suivre) {
  const amont = http.request({ ...cible, method: req.method, path: req.url, headers: entetes }, (r) => {
    res.writeHead(r.statusCode, r.headers);
    r.on('error', () => res.destroy());
    r.pipe(res);
  });
  if (suivre) {
    const couper = () => { res.destroy(); amont.destroy(); };
    appelsEnCours.add(couper);
    res.on('close', () => appelsEnCours.delete(couper));
  }
  amont.on('error', () => { if (res.headersSent) res.destroy(); else repondre(res, 502, 'Le navigateur ne répond pas encore.'); });
  res.on('close', () => amont.destroy());
  if (corps) amont.end(corps); else req.pipe(amont);
}

async function claude(req, res) {
  const m = /^Bearer (.+)$/.exec(req.headers.authorization || '');
  if (!m || !egal(m[1], CLE_CLAUDE)) return repondre(res, 401, 'Clé refusée.');
  const entetes = { ...req.headers, host: 'relais' };
  delete entetes.authorization; delete entetes.cookie; delete entetes.origin;
  if (req.method !== 'POST') return relayer(req, res, PILOTE, entetes);

  const corps = await lireCorps(req, 2_000_000);
  let messages;
  try { messages = JSON.parse(corps); } catch { return repondre(res, 400, 'JSON invalide.'); }
  if (Array.isArray(messages)) return repondre(res, 400, 'Envois groupés refusés.');
  const appel = messages && messages.method === 'tools/call';
  if (appel) {
    const outil = messages.params && messages.params.name;
    const refus = (text) => repondre(res, 200, { jsonrpc: '2.0', id: messages.id, result: { isError: true, content: [{ type: 'text', text }] } });
    if (main !== 'claude') return refus("L'auteur a la main sur le navigateur. Demande-lui de toucher « Donner la main à Claude » sur la page du relais, puis réessaie.");
    if (!OUTILS.has(outil)) return refus(`Outil non autorisé par le relais : ${outil}`);
    derniereAction = Date.now();
  }
  delete entetes['transfer-encoding'];
  entetes['content-length'] = corps.length;
  relayer(req, res, PILOTE, entetes, corps, appel);
}

// Fichiers de Claude : images de référence à déposer (envoi), vidéos téléchargées à reprendre (recus).
async function fichiers(req, res, chemin) {
  const m = /^Bearer (.+)$/.exec(req.headers.authorization || '');
  if (!m || !egal(m[1], CLE_CLAUDE)) return repondre(res, 401, 'Clé refusée.');
  if (main !== 'claude') return repondre(res, 409, "L'auteur a la main sur le navigateur.");
  if (chemin === '/fichiers' && req.method === 'GET') {
    const liste = {};
    for (const d of ['envoi', 'recus']) {
      liste[d] = fs.readdirSync(path.join(ECHANGES, d), { recursive: true, withFileTypes: true })
        .filter((f) => f.isFile() && /\.(mp4|mov|webm|zip|png|jpe?g|webp)$/i.test(f.name)).map((f) => {
          const p = path.join(f.parentPath, f.name); const s = fs.statSync(p);
          return { nom: path.relative(path.join(ECHANGES, d), p), taille: s.size, date: s.mtime };
        });
    }
    return repondre(res, 200, liste);
  }
  let voulu = '';
  try { voulu = decodeURIComponent(chemin); } catch { /* refusé juste après */ }
  const [, dossier, nom] = /^\/fichiers\/(envoi|recus)\/(.+)$/.exec(voulu) || [];
  // Le pilote range les vidéos reçues dans un sous-dossier par session.
  const parties = (nom || '').split('/');
  if (parties.length > (dossier === 'recus' ? 2 : 1) || !parties.every((n) => NOM.test(n))) return repondre(res, 400, 'Nom de fichier refusé.');
  const cible = path.join(ECHANGES, dossier, nom);
  if (req.method === 'PUT') {
    if (dossier !== 'envoi' || !IMAGE.test(nom)) return repondre(res, 400, 'Seules des images peuvent être déposées, dans envoi.');
    fs.writeFileSync(cible, await lireCorps(req, 30_000_000));
    return repondre(res, 201, { chemin: cible });
  }
  if (req.method !== 'GET') return repondre(res, 405, 'Méthode refusée.');
  const s = fs.lstatSync(cible, { throwIfNoEntry: false });
  if (!s || !s.isFile()) return repondre(res, 404, 'Fichier introuvable.');
  res.writeHead(200, { 'Content-Type': 'application/octet-stream', 'Content-Length': s.size, 'Cache-Control': 'no-store' });
  fs.createReadStream(cible).on('error', () => res.destroy()).pipe(res);
}
// Le disque du serveur ne se remplit pas : tout fichier d'échange disparaît après 7 jours.
setInterval(() => {
  for (const d of ['envoi', 'recus', 'tmp']) {
    for (const f of fs.readdirSync(path.join(ECHANGES, d))) {
      const p = path.join(ECHANGES, d, f);
      if (Date.now() - fs.lstatSync(p).mtimeMs > 7 * 86400000) fs.rmSync(p, { recursive: true, force: true });
    }
  }
}, 3600000);

async function traiter(req, res) {
  const chemin = req.url.split('?')[0];
  if (chemin === '/sante') return repondre(res, 200, 'ok');
  if (chemin === '/mcp') return claude(req, res);
  if (chemin === '/fichiers' || chemin.startsWith('/fichiers/')) return fichiers(req, res, chemin);
  if (req.method === 'GET' && Object.hasOwn(PUBLICS, chemin)) return fichier(res, PUBLICS[chemin]);

  if (chemin === '/api/connexion' && req.method === 'POST') {
    if (!memeOrigine(req)) return repondre(res, 403, 'Origine refusée.');
    if (tropDEchecs()) return repondre(res, 429, 'Trop d’essais. Réessayez dans 15 minutes.');
    let saisi = '';
    try { saisi = JSON.parse(await lireCorps(req, 4096)).motDePasse; } catch { /* traité comme un mot de passe faux */ }
    if (!egal(saisi, MOT_DE_PASSE)) { echecs.push(Date.now()); return repondre(res, 401, 'Mot de passe incorrect.'); }
    const exp = Math.floor(Date.now() / 1000) + DUREE;
    const sur = ORIGINE.startsWith('https:') ? ' Secure;' : '';
    return repondre(res, 200, { ok: true }, { 'Set-Cookie': `relais=${exp}.${signer(exp)}; Path=/; Max-Age=${DUREE}; HttpOnly;${sur} SameSite=Strict` });
  }

  if (!connecte(req)) {
    if (chemin === '/') { res.writeHead(302, { Location: '/connexion' }); return res.end(); }
    return repondre(res, 401, 'Connexion nécessaire.');
  }
  if (req.method === 'GET' && Object.hasOwn(PRIVES, chemin)) return fichier(res, PRIVES[chemin]);
  if (chemin === '/api/main') {
    if (req.method === 'POST') {
      if (!memeOrigine(req)) return repondre(res, 403, 'Origine refusée.');
      let voulu;
      try { voulu = JSON.parse(await lireCorps(req, 1024)).main; } catch { /* refusé juste après */ }
      if (voulu !== 'humain' && voulu !== 'claude') return repondre(res, 400, 'Valeur inconnue.');
      main = voulu;
      // Reprendre la main coupe la réponse en cours : Claude ne reçoit plus rien.
      if (main === 'humain') for (const couper of appelsEnCours) couper();
    }
    return repondre(res, 200, { main, derniereAction });
  }
  if (chemin.startsWith('/ecran/')) {
    const entetes = { ...req.headers }; delete entetes.cookie;
    return relayer(req, res, ECRAN, entetes);
  }
  repondre(res, 404, 'Page introuvable.');
}

const serveur = http.createServer((req, res) => {
  traiter(req, res).catch((e) => { console.error(e.message); if (!res.headersSent) repondre(res, 500, 'Erreur du relais.'); });
});
// Image et clavier du navigateur distant (WebSocket).
serveur.on('upgrade', (req, prise, tete) => {
  prise.on('error', () => prise.destroy());
  if (!req.url.startsWith('/ecran/') || !connecte(req) || !memeOrigine(req)) return prise.end('HTTP/1.1 403 Forbidden\r\n\r\n');
  const entetes = { ...req.headers }; delete entetes.cookie;
  const amont = http.request({ ...ECRAN, path: req.url, headers: entetes });
  amont.on('upgrade', (r, p, t) => {
    p.on('error', () => prise.destroy()); prise.on('close', () => p.destroy()); p.on('close', () => prise.destroy());
    prise.write(`HTTP/1.1 101 Switching Protocols\r\n${Object.entries(r.headers).map(([k, v]) => `${k}: ${v}`).join('\r\n')}\r\n\r\n`);
    if (t.length) prise.write(t);
    if (tete.length) p.write(tete);
    p.pipe(prise); prise.pipe(p);
  });
  amont.on('response', () => prise.destroy());
  amont.on('error', () => prise.destroy());
  amont.end();
});
serveur.requestTimeout = 0;
serveur.listen(8080, () => console.log(`Relais prêt pour ${ORIGINE}`));
