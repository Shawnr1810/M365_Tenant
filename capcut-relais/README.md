# Relais CapCut

Un deuxième navigateur sur votre serveur, réservé à CapCut et séparé de celui de Sherpa. Vous vous connectez vous-même depuis la tablette ; Claude utilise ensuite la même session pour créer les clips, sans ordinateur allumé. Même principe que [le relais Sherpa](../sherpa-relais/README.md).

> **À lire avant de donner la main à Claude.** Les conditions de CapCut n'ont pas pu être vérifiées : si elles interdisent l'usage automatisé, le compte peut être suspendu. Le relais ne cherche pas à dissimuler l'automatisation.

## Installation (dans Termius)
Il faut Docker, Caddy et 2,8 Go de mémoire libre ; sinon rien n'est démarré.

1. Chez votre hébergeur de domaine, créez une adresse (`capcut.mondomaine.fr`) qui pointe vers le serveur.
2. Dans ce dossier : `./installer.sh capcut.mondomaine.fr`, puis `./installer.sh caddy`.
3. Ouvrez l'adresse sur la tablette et connectez-vous à CapCut, cadre orange (« Vous avez la main »).
4. Enregistrez la clé (`./installer.sh cle`) dans le formulaire sécurisé de Claude, jamais dans une discussion.

## Ce qui vous protège
- Claude ne voit et ne peut rien tant que vous ne lui donnez pas la main.
- Le navigateur n'ouvre que CapCut et les pages de connexion TikTok, Google, Apple et Facebook ; pas la page de publication TikTok.
- En cas de manque de mémoire, ce navigateur s'arrête en premier, avant les autres applications.

## Échange de fichiers (pour Claude)
Avec la clé, et seulement quand Claude a la main :
- `PUT /fichiers/envoi/<nom>.png` dépose une image de référence (30 Mo maximum), à donner ensuite à `browser_file_upload` sous `/echanges/envoi/<nom>.png` ;
- `GET /fichiers` liste les fichiers, `GET /fichiers/recus/<nom>` récupère une vidéo téléchargée.

Tout est effacé après 7 jours.

## Dépannage
- **Page « bloquée par l'administrateur »**, y compris pendant un téléchargement : ajoutez son domaine dans `sites-autorises.json`, puis `docker compose up -d --force-recreate navigateur pilote`.
- **Arrêter** : `./installer.sh stop`. Le dossier `donnees` contient votre session CapCut : ne le partagez pas.
