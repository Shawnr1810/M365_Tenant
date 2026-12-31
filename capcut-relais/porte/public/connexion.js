const erreur = document.getElementById('erreur');
document.getElementById('formulaire').addEventListener('submit', async (e) => {
  e.preventDefault();
  erreur.textContent = '';
  try {
    const r = await fetch('/api/connexion', { method: 'POST', body: JSON.stringify({ motDePasse: document.getElementById('mdp').value }) });
    if (r.ok) location.replace('/'); else erreur.textContent = await r.text();
  } catch { erreur.textContent = 'Le relais ne répond pas. Vérifiez votre connexion.'; }
});
