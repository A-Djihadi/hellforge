#!/usr/bin/env bash
# Installe ou met à jour la Forge dans /opt/forge. Idempotent.
# Prérequis : le dossier templates/forge copié dans /tmp/forge-modele, et /tmp/forge-modele/.env.instance
# Usage : sudo bash installer-forge.sh
set -euo pipefail
[[ $EUID -eq 0 ]] || { echo "À lancer avec sudo" >&2; exit 1; }
MODELE=/tmp/forge-modele; CIBLE=/opt/forge; SECRETS=$CIBLE/.secrets
[[ -f $MODELE/.env.instance ]] || { echo "Modèle absent : $MODELE" >&2; exit 1; }
# shellcheck disable=SC1091
source "$MODELE/.env.instance"

echo "==> Fichiers de la Forge"
install -d -m 755 "$CIBLE" "$CIBLE/data" "$CIBLE/doc" "$CIBLE/recettes"
id runner &>/dev/null && chown runner "$CIBLE/recettes"
touch "$CIBLE/recettes/.vide.caddy"
install -d -m 700 "$SECRETS"
# Les modèles sont recopiés à chaque passage ; les données (data/) et le contenu de doc/ ne sont jamais écrasés.
cp -r "$MODELE"/{compose.yml,Caddyfile,portail,grafana,prometheus.yml.modele,blackbox.yml} "$CIBLE"/
[[ -f $CIBLE/doc/mkdocs.yml ]] || cp -r "$MODELE"/doc/. "$CIBLE/doc/"

echo "==> Accès générés sur le serveur (jamais affichés ici)"
gen() { [[ -s $SECRETS/$1 ]] || (umask 077; openssl rand -base64 33 | tr -d '/+=' | cut -c1-32 > "$SECRETS/$1"); }
gen portail-mdp
gen alertes-sujet
gen restic-mdp
HASH=$(docker run --rm caddy:2-alpine caddy hash-password --plaintext "$(cat "$SECRETS/portail-mdp")")

echo "==> Fichier .env"
umask 077
cat > "$CIBLE/.env" <<ENV
NOM_FORGE="${NOM_FORGE}"
DOMAINE_PORTAIL=forge.${DOMAINE}
DOMAINE_COFFRE=coffre.${DOMAINE}
DOMAINE_SUIVI=suivi.${DOMAINE}
DOMAINE_DOC=doc.${DOMAINE}
DOMAINE_ALERTES=alertes.${DOMAINE}
DOMAINE_SITE=${DOMAINE_SITE}
PORTAIL_UTILISATEUR=${ADMIN}
PORTAIL_HASH='${HASH}'
COFFRE_INSCRIPTIONS=${COFFRE_INSCRIPTIONS:-true}
ENV
umask 022
sed -e "s|__IP_SITE__|${IP_SITE}|g" -e "s|__DOMAINE_SITE__|${DOMAINE_SITE}|g" \
    "$CIBLE/prometheus.yml.modele" > "$CIBLE/prometheus.yml"
sed -i "s|__NOM_FORGE__|${NOM_FORGE}|g; s|__DOMAINE__|${DOMAINE}|g" "$CIBLE/portail/index.html"

echo "==> Documentation"
docker run --rm -v "$CIBLE/doc:/docs" squidfunk/mkdocs-material build -q -d site

echo "==> Démarrage des services"
cd "$CIBLE"
docker compose pull -q
docker compose up -d --remove-orphans
docker compose ps --format 'table {{.Service}}\t{{.Status}}'

echo "==> Ménage des recettes (plus de 72 h) et audit de sécurité hebdomadaire"
install -m 700 "$MODELE/scripts/menage-recettes.sh" /usr/local/sbin/hellforge-menage-recettes
install -m 700 "$MODELE/scripts/audit-hebdo.sh" /usr/local/sbin/hellforge-audit
printf '[Unit]\nDescription=Ménage des recettes HellForge\n[Service]\nType=oneshot\nExecStart=/usr/local/sbin/hellforge-menage-recettes\n' > /etc/systemd/system/hellforge-menage-recettes.service
printf '[Unit]\nDescription=Ménage des recettes, toutes les heures\n[Timer]\nOnCalendar=hourly\nPersistent=true\n[Install]\nWantedBy=timers.target\n' > /etc/systemd/system/hellforge-menage-recettes.timer
printf '[Unit]\nDescription=Audit de sécurité HellForge\n[Service]\nType=oneshot\nExecStart=/usr/local/sbin/hellforge-audit\n' > /etc/systemd/system/hellforge-audit.service
printf '[Unit]\nDescription=Audit de sécurité hebdomadaire\n[Timer]\nOnCalendar=Sun 04:30\nPersistent=true\n[Install]\nWantedBy=timers.target\n' > /etc/systemd/system/hellforge-audit.timer
systemctl daemon-reload && systemctl enable --now hellforge-menage-recettes.timer hellforge-audit.timer >/dev/null

echo "==> Surveillance (toutes les 5 minutes)"
install -m 700 "$MODELE/scripts/surveiller.sh" /usr/local/sbin/hellforge-surveiller
install -m 755 "$MODELE/scripts/diagnostic.sh" /usr/local/bin/hellforge-diagnostic
printf '[Unit]\nDescription=Surveillance HellForge\n[Service]\nType=oneshot\nExecStart=/usr/local/sbin/hellforge-surveiller\n' > /etc/systemd/system/hellforge-surveillance.service
printf '[Unit]\nDescription=Surveillance HellForge toutes les 5 min\n[Timer]\nOnBootSec=3min\nOnUnitActiveSec=5min\n[Install]\nWantedBy=timers.target\n' > /etc/systemd/system/hellforge-surveillance.timer
systemctl daemon-reload && systemctl enable --now hellforge-surveillance.timer >/dev/null

if [[ ! -f $SECRETS/.deja-range ]]; then
  cat > "$SECRETS/A-RANGER.txt" <<TXT
À ranger dans le coffre (coffre.${DOMAINE}), puis supprimer ce fichier :
  sudo rm /opt/forge/.secrets/A-RANGER.txt && sudo touch /opt/forge/.secrets/.deja-range

1. Portail et documentation (forge.${DOMAINE}, doc.${DOMAINE})
   identifiant : ${ADMIN}
   mot de passe : $(cat "$SECRETS/portail-mdp")
2. Sujet des alertes (appli ntfy, serveur https://alertes.${DOMAINE})
   sujet : $(cat "$SECRETS/alertes-sujet")
3. Mot de passe des sauvegardes (indispensable pour une reprise)
   $(cat "$SECRETS/restic-mdp")
TXT
  chmod 600 "$SECRETS/A-RANGER.txt"
fi
echo "==> Forge installée."
