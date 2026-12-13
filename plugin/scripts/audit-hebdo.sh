#!/usr/bin/env bash
# Audit de sécurité hebdomadaire de la Forge : durcissement du système (Lynis) et failles connues des images (Trivy).
# Résultat dans /var/lib/hellforge/audit.txt ; alerte si une faille CRITIQUE est trouvée.
set -uo pipefail
OUT=/var/lib/hellforge/audit.txt; mkdir -p /var/lib/hellforge
lynis audit system --quiet --no-colors --report-file /var/lib/hellforge/lynis.dat >/dev/null 2>&1
INDICE=$(sed -n 's/^hardening_index=//p' /var/lib/hellforge/lynis.dat)
CRIT=0; DETAIL=""
for img in $(docker ps --format '{{.Image}}' | sort -u); do
  n=$(docker run --rm -v /var/run/docker.sock:/var/run/docker.sock -v trivy-cache:/root/.cache aquasec/trivy:latest \
      image --quiet --severity CRITICAL --ignore-unfixed --format json "$img" 2>/dev/null \
      | jq '[.Results[]?.Vulnerabilities[]?] | length' 2>/dev/null || echo 0)
  (( n > 0 )) && { CRIT=$((CRIT+n)); DETAIL+="  - $img : $n faille(s) critique(s) corrigeable(s)\n"; }
done
{ echo "Audit du $(date '+%d/%m/%Y %H:%M')"; echo "Indice de durcissement (Lynis) : ${INDICE:-?}/100"
  echo "Failles critiques corrigeables dans les images : $CRIT"; printf '%b' "$DETAIL"; } > "$OUT"
if (( CRIT > 0 )); then
  # shellcheck disable=SC1091
  source /opt/forge/.env
  curl -fsS -o /dev/null -H "Title: 🔒 ${NOM_FORGE}" -H "Priority: default" \
    -d "Audit hebdomadaire : $CRIT faille(s) critique(s) à corriger par une mise à jour. Le prestataire est informé via le diagnostic." \
    "https://$DOMAINE_ALERTES/$(cat /opt/forge/.secrets/alertes-sujet)" || true
fi
