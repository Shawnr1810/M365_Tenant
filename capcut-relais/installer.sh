#!/usr/bin/env bash
# Installe ou relance le relais CapCut. N'arrête et ne modifie aucune autre application du serveur.
#   ./installer.sh capcut.mondomaine.fr   installe
#   ./installer.sh caddy                  relie l'adresse au relais dans Caddy (sauvegarde et retour arrière)
#   ./installer.sh cle                    affiche la clé à saisir dans Claude
#   ./installer.sh nouvelle-cle           remplace la clé (l'ancienne cesse de marcher)
#   ./installer.sh stop                   arrête le relais
set -euo pipefail
cd "$(dirname "$0")"
stop() { echo "ERREUR : $*" >&2; exit 1; }
lire() { sed -n "s/^$1=//p" .env; }

command -v docker >/dev/null || stop "Docker n'est pas installé."
docker compose version >/dev/null 2>&1 || stop "Le module « docker compose » manque."

case "${1:-}" in
  cle) [ -f .env ] || stop "Relais pas encore installé."; lire CLE_CLAUDE; exit ;;
  nouvelle-cle) [ -f .env ] || stop "Relais pas encore installé."
    sed -i "s/^CLE_CLAUDE=.*/CLE_CLAUDE=$(openssl rand -hex 32)/" .env
    docker compose up -d porte; echo "Nouvelle clé :"; lire CLE_CLAUDE; exit ;;
  stop) docker compose down; exit ;;
  caddy) [ -f .env ] || stop "Relais pas encore installé."
    DOMAINE=$(lire DOMAINE)
    C=$(docker ps --format '{{.Names}} {{.Image}}' | awk '$2 ~ /caddy/ {print $1; exit}')
    [ -n "$C" ] || stop "Aucun conteneur Caddy trouvé : ajoutez le bloc à la main."
    F=$(docker inspect -f '{{range .Mounts}}{{if eq .Destination "/etc/caddy/Caddyfile"}}{{.Source}}{{end}}{{end}}' "$C")
    [ -f "$F" ] || stop "Caddyfile introuvable pour le conteneur $C."
    AJOUT=non
    if grep -qF "$DOMAINE {" "$F"; then echo "Bloc déjà présent."
    else
      cp -p "$F" "$F.avant-capcut"; AJOUT=oui
      # Ajout sur place : un fichier remplacé ne serait plus vu par le conteneur.
      printf '\n%s {\n\theader X-Robots-Tag noindex\n\treverse_proxy capcut-porte:8080 {\n\t\tflush_interval -1\n\t}\n}\n' "$DOMAINE" >> "$F"
    fi
    JOURNAL=$(mktemp)
    if docker exec "$C" caddy validate --config /etc/caddy/Caddyfile >"$JOURNAL" 2>&1 \
      && docker exec "$C" caddy reload --config /etc/caddy/Caddyfile >>"$JOURNAL" 2>&1
    then echo "1. Caddy : OK"
    else
      if [ "$AJOUT" = oui ]; then cat "$F.avant-capcut" > "$F"; echo "Ancien Caddyfile remis en place."; fi
      tail -5 "$JOURNAL"; stop "Caddy a refusé la configuration."
    fi
    docker exec "$C" wget -qO- http://capcut-porte:8080/sante >/dev/null 2>&1 && echo "2. Caddy joint le relais : OK" || echo "2. Caddy joint le relais : NON"
    ADR=$(getent ahosts "$DOMAINE" | awk '{print $1}' | sort -u | xargs || true)
    echo "3. Adresse chez l'hébergeur : ${ADR:-ABSENTE (créer une entrée A)}"
    [ -n "$ADR" ] || exit 0
    for _ in $(seq 10); do R=$(curl -sS -m 5 "https://$DOMAINE/sante" 2>&1) && [ "$R" = ok ] && break; sleep 3; done
    echo "4. Relais sur Internet : $R"; exit ;;
  "") [ -f .env ] || stop "Indiquez l'adresse : ./installer.sh capcut.mondomaine.fr" ;;
  *) [[ "$1" =~ ^[a-z0-9-]+(\.[a-z0-9-]+)+$ ]] || stop "Adresse invalide : $1"
    if [ -f .env ]; then sed -i "s/^DOMAINE=.*/DOMAINE=$1/" .env
    else
      read -rsp "Choisissez le mot de passe du relais (12 caractères minimum, lettres et chiffres) : " MDP; echo
      [[ "$MDP" =~ ^[A-Za-z0-9_.-]{12,}$ ]] || stop "12 caractères minimum, uniquement lettres, chiffres, point, tiret ou souligné."
      (umask 077; printf 'DOMAINE=%s\nMOT_DE_PASSE=%s\nCLE_CLAUDE=%s\nSECRET_SESSION=%s\nOUTILS_EN_PLUS=\n' \
        "$1" "$MDP" "$(openssl rand -hex 32)" "$(openssl rand -hex 32)" > .env)
    fi ;;
esac
DOMAINE=$(lire DOMAINE)

if [ -z "$(docker compose ps -q navigateur 2>/dev/null)" ]; then
  LIBRE=$(awk '/MemAvailable/{print int($2/1024)}' /proc/meminfo)
  [ "$LIBRE" -ge 2800 ] || stop "Seulement $LIBRE Mo de mémoire libre ; il en faut 2800 pour ne gêner ni Sherpa ni le reste du serveur. Rien n'a été démarré."
fi
[ "$(df -Pm . | awk 'NR==2{print $4}')" -ge 7000 ] || docker image inspect linuxserver/chromium:3444baf2-ls70 >/dev/null 2>&1 \
  || stop "Il faut 7 Go de disque libre. Rien n'a été démarré."
install -d -m 700 donnees
install -d -m 700 -o 1000 -g 1000 echanges echanges/envoi echanges/recus echanges/tmp

# Caddy dans Docker : la porte rejoint son réseau pour être joignable sous le nom « capcut-porte ».
CADDY=$(docker ps --format '{{.Names}} {{.Image}}' | awk '$2 ~ /caddy/ {print $1; exit}')
CIBLE=127.0.0.1:8098
rm -f compose.override.yml
if [ -n "$CADDY" ]; then
  RESEAU=$(docker inspect -f '{{range $n, $_ := .NetworkSettings.Networks}}{{println $n}}{{end}}' "$CADDY" | sed '/^$/d' | head -1)
  if [ "$RESEAU" != host ]; then
    CIBLE=capcut-porte:8080
    printf 'services:\n  porte:\n    networks:\n      interne: {}\n      caddy:\n        aliases: [capcut-porte]\nnetworks:\n  caddy:\n    external: true\n    name: %s\n' "$RESEAU" > compose.override.yml
  fi
fi

docker compose up -d
for _ in $(seq 30); do curl -fs http://127.0.0.1:8098/sante >/dev/null && break; sleep 1; done
curl -fs http://127.0.0.1:8098/sante >/dev/null || stop "La porte ne répond pas : docker compose logs porte"

cat <<FIN

Le relais tourne. Pour le relier à Caddy : ./installer.sh caddy
Ce bloc sera ajouté au Caddyfile s'il n'y est pas déjà :

$DOMAINE {
	header X-Robots-Tag noindex
	reverse_proxy $CIBLE {
		flush_interval -1
	}
}
FIN
if [ -n "$CADDY" ]; then
  echo; echo "Caddyfile utilisé par le conteneur « $CADDY » :"
  docker inspect -f '{{range .Mounts}}{{println .Source "->" .Destination}}{{end}}' "$CADDY" | grep -i caddyfile || echo "(à retrouver dans son dossier de déploiement)"
fi
echo; echo "Ensuite, demandez à Claude d'ouvrir le formulaire sécurisé. La clé s'affiche avec : ./installer.sh cle"
