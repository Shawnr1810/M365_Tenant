#!/usr/bin/env bash
# Installe ou relance le relais Sherpa. N'arrête et ne modifie aucune autre application du serveur.
#   ./installer.sh sherpa.mondomaine.fr   installe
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
  "") [ -f .env ] || stop "Indiquez l'adresse : ./installer.sh sherpa.mondomaine.fr" ;;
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
  [ "$LIBRE" -ge 1500 ] || stop "Seulement $LIBRE Mo de mémoire libre ; il en faut 1500. Rien n'a été démarré."
fi
[ "$(df -Pm . | awk 'NR==2{print $4}')" -ge 7000 ] || docker image inspect linuxserver/chromium:3444baf2-ls70 >/dev/null 2>&1 \
  || stop "Il faut 7 Go de disque libre. Rien n'a été démarré."
install -d -m 700 donnees

# Caddy dans Docker : la porte rejoint son réseau pour être joignable sous le nom « sherpa-porte ».
CADDY=$(docker ps --format '{{.Names}} {{.Image}}' | awk '$2 ~ /caddy/ {print $1; exit}')
CIBLE=127.0.0.1:8099
rm -f compose.override.yml
if [ -n "$CADDY" ]; then
  RESEAU=$(docker inspect -f '{{range $n, $_ := .NetworkSettings.Networks}}{{println $n}}{{end}}' "$CADDY" | sed '/^$/d' | head -1)
  if [ "$RESEAU" != host ]; then
    CIBLE=sherpa-porte:8080
    printf 'services:\n  porte:\n    networks:\n      interne: {}\n      caddy:\n        aliases: [sherpa-porte]\nnetworks:\n  caddy:\n    external: true\n    name: %s\n' "$RESEAU" > compose.override.yml
  fi
fi

docker compose up -d
for _ in $(seq 30); do curl -fs http://127.0.0.1:8099/sante >/dev/null && break; sleep 1; done
curl -fs http://127.0.0.1:8099/sante >/dev/null || stop "La porte ne répond pas : docker compose logs porte"

cat <<FIN

Le relais tourne. Il reste à ajouter ce bloc au Caddyfile, puis à recharger Caddy :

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
