#!/usr/bin/env bash
# Diagnostic en lecture seule d'un serveur HellForge. Ne modifie rien. N'affiche aucun secret.
set -uo pipefail
echo "## $(hostname) — $(date '+%d/%m/%Y %H:%M')"
echo "- Système : $(. /etc/os-release; echo "$PRETTY_NAME"), en marche depuis $(uptime -p | sed 's/up //')"
echo "- Disque / : $(df -h --output=pcent,avail / | tail -1 | awk '{print $1" utilisé, "$2" libres"}')"
echo "- Mémoire : $(free -h | awk '/Mem/{print $3" / "$2}')"
echo "- Pare-feu : $(sudo ufw status | head -1)"
echo "- Anti-intrusion : $(systemctl is-active fail2ban), IP bannies : $(sudo fail2ban-client status sshd 2>/dev/null | sed -n 's/.*Currently banned:\s*//p')"
echo "- Mises à jour en attente : $(apt list --upgradable 2>/dev/null | grep -vc Listing)"
[[ -f /var/run/reboot-required ]] && echo "- Redémarrage requis (sera fait automatiquement à 3 h 30)"
for d in /opt/forge /opt/site; do
  [[ -f $d/compose.yml ]] && { echo "- Services ($d) :"; (cd "$d" && sudo docker compose ps --format '  - {{.Service}} : {{.Status}}'); }
done
for u in hellforge-sauvegarde.timer hellforge-miroir.timer hellforge-surveillance.timer hellforge-pilotage; do
  systemctl list-unit-files "$u" >/dev/null 2>&1 && systemctl cat "$u" >/dev/null 2>&1 && echo "- $u : $(systemctl is-active "$u")"
done
systemctl list-units --plain --no-legend 'actions.runner.*' 2>/dev/null | awk '{print "- runner GitHub : "$3}'
[[ -f /var/lib/hellforge-derniere-sauvegarde ]] && echo "- Dernière sauvegarde envoyée : $(cat /var/lib/hellforge-derniere-sauvegarde)"
[[ -f /srv/miroirs/.derniere-copie ]] && echo "- Dernière copie du code : $(cat /srv/miroirs/.derniere-copie)"
[[ -f /opt/forge/portail/etat.json ]] && echo "- État surveillance : $(cat /opt/forge/portail/etat.json | tr -d '\n')"
echo "- Erreurs système récentes (24 h) : $(sudo journalctl -p err --since -24h --no-pager -q | wc -l)"
echo "- Audit sécurité : $(sed -n 2,3p /var/lib/hellforge/audit.txt 2>/dev/null | tr "\n" " ")"
n=$(sudo docker ps --filter label=hellforge.recette --format "{{.Label \"com.docker.compose.project\"}}" 2>/dev/null | sort -u | wc -l); echo "- Environnements de recette actifs : $n"
