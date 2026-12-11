#!/usr/bin/env bash
# Test de reprise : restaure la dernière sauvegarde du site DEPUIS LA FORGE SEULE et vérifie qu'elle est complète.
# Ne touche jamais au serveur Site. Écrit un compte rendu dans la documentation.
set -euo pipefail
[[ $EUID -eq 0 ]] || { echo "À lancer avec sudo" >&2; exit 1; }
export RESTIC_PASSWORD_FILE=/opt/forge/.secrets/restic-mdp RESTIC_REPOSITORY=/srv/sauvegardes/depots/site
DEST=/tmp/reprise-$(date +%Y%m%d-%H%M); DEBUT=$(date +%s)
restic snapshots --latest 3
restic restore latest --target "$DEST"
NB=$(find "$DEST" -type f | wc -l)
COMPOSE=$(find "$DEST" -name compose.yml -path '*opt/site*' | head -1)
[[ -n $COMPOSE ]] && docker compose -f "$COMPOSE" config -q && OK_COMPOSE=oui || OK_COMPOSE=non
DUREE=$(( $(date +%s) - DEBUT ))
LIGNE="| $(date '+%d/%m/%Y %H:%M') | $NB fichiers | configuration valide : $OK_COMPOSE | ${DUREE} s |"
J=/opt/forge/doc/docs/reprise.md
grep -q '^| Date' "$J" || printf '\n## Journal des tests\n\n| Date | Restauré | Contrôle | Durée |\n|---|---|---|---|\n' >> "$J"
echo "$LIGNE" >> "$J"
docker run --rm -v /opt/forge/doc:/docs squidfunk/mkdocs-material build -q -d site
rm -rf "$DEST"
echo "Résultat : $LIGNE"
[[ $OK_COMPOSE == oui ]]
