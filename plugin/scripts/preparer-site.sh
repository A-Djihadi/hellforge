#!/usr/bin/env bash
# Prépare le serveur Site dans /opt/site : Caddy (HTTPS), page d'attente, métriques, compte de déploiement.
# Prérequis : templates/site copié dans /tmp/site-modele avec .env.instance
set -euo pipefail
[[ $EUID -eq 0 ]] || { echo "À lancer avec sudo" >&2; exit 1; }
MODELE=/tmp/site-modele; CIBLE=/opt/site
# shellcheck disable=SC1091
source "$MODELE/.env.instance"
install -d -m 755 "$CIBLE" "$CIBLE/www" "$CIBLE/sites" /opt/projets
touch "$CIBLE/sites/.vide.caddy"
cp "$MODELE"/{compose.yml,Caddyfile} "$CIBLE"/
[[ -f $CIBLE/www/index.html ]] || cp "$MODELE/attente.html" "$CIBLE/www/index.html"
printf 'DOMAINE_SITE=%s\n' "$DOMAINE_SITE" > "$CIBLE/.env"

# Compte utilisé par le runner de la Forge pour déployer (clé ajoutée par /hellforge:runner-github).
id deploiement &>/dev/null || adduser --disabled-password --gecos "" deploiement >/dev/null
usermod -aG docker deploiement
install -d -m 700 -o deploiement -g deploiement /home/deploiement/.ssh
chown -R deploiement:deploiement "$CIBLE/sites" /opt/projets

cd "$CIBLE"
docker compose pull -q
docker compose up -d --remove-orphans
docker compose ps --format 'table {{.Service}}\t{{.Status}}'
echo "==> Serveur Site prêt sur https://$DOMAINE_SITE"
