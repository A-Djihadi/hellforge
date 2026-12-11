#!/usr/bin/env bash
# Arrête les environnements de recette de plus de 72 h (la Forge n'est pas un serveur de production).
set -uo pipefail
MAX=$((72*3600)); maintenant=$(date +%s)
docker ps -a --filter label=hellforge.recette --format '{{.Label "com.docker.compose.project"}} {{.CreatedAt}}' \
| sort -u -k1,1 | while read -r projet date heure _; do
  age=$(( maintenant - $(date -d "$date $heure" +%s) ))
  if (( age > MAX )); then
    docker compose -p "$projet" down -v --remove-orphans >/dev/null 2>&1 || docker ps -aq --filter "label=com.docker.compose.project=$projet" | xargs -r docker rm -f
    rm -f "/opt/forge/recettes/$projet.caddy"
    echo "Recette $projet arrêtée (plus de 72 h)."
  fi
done
docker exec forge-caddy-1 caddy reload --config /etc/caddy/Caddyfile >/dev/null 2>&1 || true
docker image prune -f --filter "until=168h" >/dev/null
