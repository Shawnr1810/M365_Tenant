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
