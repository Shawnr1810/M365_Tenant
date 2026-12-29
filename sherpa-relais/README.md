# Relais Sherpa

Un navigateur qui reste ouvert sur votre serveur. Vous l'affichez sur la tablette et vous vous connectez vous-même à Sherpa ; Claude utilise ensuite **la même session**. Aucun ordinateur allumé n'est nécessaire.

> **À lire avant de donner la main à Claude.** Les conditions de Pocket FM semblent interdire l'accès au service par un « automated system » et permettre la fermeture d'un compte sans préavis. Ce texte a été relevé par un moteur de recherche, pas sur la page en ligne : relisez les [conditions actuelles](https://pocketfm.com/terms-and-conditions) et demandez un accord écrit à l'assistance aux auteurs. Le relais ne cherche pas à dissimuler l'automatisation.

## Ce qui vous protège
- Au démarrage, **vous** avez la main : Claude ne voit rien, même pas votre connexion.
- « Reprendre la main » bloque aussitôt toute nouvelle action de Claude. Un clic déjà parti peut aboutir.
- Le navigateur n'ouvre que `pocketfm.com` et les pages de connexion Google et Apple.
- Claude ne dispose que d'une liste d'outils de navigation. L'exécution de code est refusée par le serveur.
- Votre mot de passe Sherpa n'est jamais demandé par le relais ni par Claude.

## Installation (depuis la tablette, dans Termius)
Il faut Docker, Caddy, 1,5 Go de mémoire libre et 7 Go de disque.

1. Chez votre hébergeur de domaine, créez une adresse (par exemple `sherpa.mondomaine.fr`) qui pointe vers le serveur.
2. Sur le serveur, dans le dossier `sherpa-relais` : `./installer.sh sherpa.mondomaine.fr`
3. `./installer.sh caddy` ajoute l'adresse au Caddyfile (avec sauvegarde) et vérifie l'accès.
4. Ouvrez l'adresse sur la tablette, puis « Ajouter à l'écran d'accueil ».

## Saisir la clé de Claude, sans passer par la discussion
Affichez la clé avec `./installer.sh cle` et copiez-la. Puis, au choix :

- **Sessions Claude Code et leurs tâches planifiées** : demandez à Claude d'ouvrir le formulaire sécurisé pour l'adresse du relais (en-tête `Authorization`, préfixe `Bearer`) et collez-y la clé. Elle est ajoutée aux requêtes sans que Claude la voie. Toutes les sessions du même environnement peuvent alors joindre le relais.
- **Application Claude** : dans claude.ai, Personnaliser › Connecteurs, ajoutez un connecteur personnalisé avec l'URL `https://<adresse>/mcp` et une clé API envoyée en `Authorization: Bearer`.

Ne collez jamais la clé dans une discussion. En cas de doute : `./installer.sh nouvelle-cle`.

## Utilisation
1. Ouvrez le relais, touchez la page, connectez-vous à Sherpa (le bouton clavier est en bas à droite).
2. Touchez « Donner la main à Claude », puis demandez-lui de publier.
3. Touchez « Reprendre la main » quand c'est fini. Pour une publication de nuit, laissez la main à Claude ; après un redémarrage du serveur, elle vous revient.

## Dépannage
- **Page de connexion bloquée par l'administrateur** : ajoutez son domaine dans `sites-autorises.json`, puis `docker compose up -d --force-recreate navigateur pilote`.
- **Arrêter** : `./installer.sh stop`. Le dossier `donnees` contient votre session Sherpa : ne le partagez pas.

## Client pour Claude

`client/sherpa.py` publie un épisode en une commande (texte recontrôlé mot à mot avant « Publish »). Aide en tête du fichier ; l'adresse du relais se donne par `SHERPA_URL`, la clé n'y figure jamais.
