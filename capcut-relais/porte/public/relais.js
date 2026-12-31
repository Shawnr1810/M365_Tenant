const $ = (id) => document.getElementById(id);
let main = 'humain';
function afficher(etat) {
  main = etat.main;
  const claude = main === 'claude';
  document.body.dataset.main = main;
  $('titre').textContent = claude ? 'Claude a la main' : 'Vous avez la main';
  const heure = etat.derniereAction && new Date(etat.derniereAction).toLocaleTimeString('fr-FR', { hour: '2-digit', minute: '2-digit' });
  $('detail').textContent = claude
    ? (heure ? `Dernière action de Claude à ${heure}.` : 'Il voit cette page et peut y travailler.')
    : 'Claude ne peut rien voir ni faire.';
  $('bascule').textContent = claude ? 'Reprendre la main' : 'Donner la main à Claude';
}
async function appeler(options) {
  try {
    const r = await fetch('/api/main', options);
    if (r.status === 401) return location.replace('/connexion');
    if (!r.ok) throw new Error();
    afficher(await r.json());
  } catch {
    $('titre').textContent = 'Relais injoignable';
    $('detail').textContent = 'État inconnu. Nouvel essai dans quelques secondes.';
  }
}
$('bascule').addEventListener('click', () =>
  appeler({ method: 'POST', body: JSON.stringify({ main: main === 'claude' ? 'humain' : 'claude' }) }));
appeler();
setInterval(appeler, 5000);

// Défilement à un doigt : réglage de l'écran distant, renvoyé tant qu'il finit de se charger.
const ecran = $('ecran');
ecran.addEventListener('load', () => {
  for (const delai of [1000, 3000, 6000, 12000]) {
    setTimeout(() => ecran.contentWindow.postMessage({ type: 'setTouchScroll', value: true }, location.origin), delai);
  }
});
// Sur téléphone, le navigateur distant garde une largeur utilisable et s'affiche en réduit, sans être coupé.
const LARGEUR_MIN = 640;
const ajuster = () => {
  const echelle = Math.min(1, ecran.parentElement.clientWidth / LARGEUR_MIN);
  ecran.style.width = ecran.style.height = `${100 / echelle}%`;
  ecran.style.transform = `scale(${echelle})`;
};
addEventListener('resize', ajuster);
ajuster();
