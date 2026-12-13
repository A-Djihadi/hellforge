#!/usr/bin/env bash
# Surveillance de la Forge, toutes les 5 minutes (timer systemd).
# Écrit l'état pour le portail et envoie une alerte en français sur le téléphone (ntfy)
# seulement quand un état CHANGE (pas de rafale).
set -uo pipefail
ENV=/opt/forge/.env; SECRETS=/opt/forge/.secrets; ETAT_DIR=/var/lib/hellforge; mkdir -p "$ETAT_DIR"
# shellcheck disable=SC1090
source "$ENV"
SUJET=$(cat "$SECRETS/alertes-sujet")

declare -A ETAT MSG
verif() { # nom, commande, message si KO
  if eval "$2" >/dev/null 2>&1; then ETAT[$1]=ok; else ETAT[$1]=ko; MSG[$1]=$3; fi
}
http_ok() { curl -fsS -o /dev/null --max-time 15 "$1"; }
http_repond() { local c; c=$(curl -s -o /dev/null -w '%{http_code}' --max-time 15 "$1"); [[ $c =~ ^(2|3|401) ]]; }
recent() { [[ -f $1 ]] && (( $(date +%s) - $(date -d "$(cat "$1")" +%s) < $2 )); }
cible_site=$(sed -n 's/^DOMAINE_SITE=//p' "$ENV")

verif site      "http_ok https://$cible_site"                                  "Le site $cible_site ne répond pas."
verif coffre    "http_ok https://$DOMAINE_COFFRE/alive"                        "Le coffre ne répond pas."
verif suivi     "http_ok https://$DOMAINE_SUIVI/api/health"                    "Le tableau de suivi ne répond pas."
verif portail   "http_repond https://$DOMAINE_PORTAIL"                         "Le portail ne répond pas."
verif disque    "[[ \$(df --output=pcent / | tail -1 | tr -dc 0-9) -lt 85 ]]"  "Le disque de la Forge est rempli à plus de 85 %."
verif sauvegarde_site  "[[ -n \$(find /srv/sauvegardes/depots/site/snapshots -type f -mmin -1560 2>/dev/null | head -1) ]]" "Aucune sauvegarde du site depuis plus de 26 h."
verif sauvegarde_forge "recent /var/lib/hellforge-derniere-sauvegarde 93600"   "Aucune sauvegarde de la Forge depuis plus de 26 h."
verif miroir    "recent /srv/miroirs/.derniere-copie 10800"                     "La copie du code (miroir GitHub) n'a pas tourné depuis 3 h."
verif runner    "systemctl is-active --quiet 'actions.runner.*'"                "Le runner GitHub de la Forge est arrêté."
verif pilotage  "systemctl is-active --quiet hellforge-pilotage"                "Le pilotage par téléphone (Claude Remote Control) est arrêté."

# État pour le portail
{
  echo "{\"maj\":\"$(date -Is)\",\"verifs\":{"
  premier=1
  for k in "${!ETAT[@]}"; do
    [[ $premier == 1 ]] || echo ","; premier=0
    printf '"%s":"%s"' "$k" "${ETAT[$k]}"
  done
  echo "}}"
} > /opt/forge/portail/etat.json.tmp && mv /opt/forge/portail/etat.json.tmp /opt/forge/portail/etat.json

# Alertes sur changement d'état
for k in "${!ETAT[@]}"; do
  avant=$(cat "$ETAT_DIR/$k" 2>/dev/null || echo ok)
  if [[ ${ETAT[$k]} != "$avant" ]]; then
    if [[ ${ETAT[$k]} == ko ]]; then
      texte="${MSG[$k]} Rien à faire de votre côté pour l'instant : ouvrez Claude sur votre téléphone et demandez « diagnostic de la Forge », ou prévenez votre prestataire."
      titre="⚠️ ${NOM_FORGE}"; prio=high
    else
      texte="Retour à la normale : $k."; titre="✅ ${NOM_FORGE}"; prio=default
    fi
    curl -fsS -o /dev/null -H "Title: $titre" -H "Priority: $prio" -d "$texte" "https://$DOMAINE_ALERTES/$SUJET" || true
    echo "${ETAT[$k]}" > "$ETAT_DIR/$k"
  fi
done
