#!/usr/bin/env bash
# Copie miroir des dépôts GitHub sur la Forge (/srv/miroirs), toutes les heures.
#   cle                     : crée et affiche la clé publique de lecture (à ajouter en « deploy key » sur chaque dépôt)
#   installer <orga> <dépôts…> : programme la copie
set -euo pipefail
[[ $EUID -eq 0 ]] || { echo "À lancer avec sudo" >&2; exit 1; }
case ${1:?action} in
cle)
  [[ -f /root/.ssh/miroir_ed25519 ]] || ssh-keygen -q -t ed25519 -N "" -C "miroir@$(hostname)" -f /root/.ssh/miroir_ed25519
  cat /root/.ssh/miroir_ed25519.pub ;;
installer)
  ORGA=${2:?orga}; shift 2
  install -d -m 700 /srv/miroirs
  cat > /usr/local/sbin/hellforge-miroir <<SCRIPT
#!/usr/bin/env bash
set -euo pipefail
export GIT_SSH_COMMAND="ssh -i /root/.ssh/miroir_ed25519 -o StrictHostKeyChecking=accept-new"
for d in $*; do
  if [[ -d /srv/miroirs/\$d.git ]]; then git -C /srv/miroirs/\$d.git remote update --prune
  else git clone --mirror "git@github.com:$ORGA/\$d.git" /srv/miroirs/\$d.git; fi
done
date -Is > /srv/miroirs/.derniere-copie
SCRIPT
  chmod 700 /usr/local/sbin/hellforge-miroir
  printf '[Unit]\nDescription=Miroir Git HellForge\n[Service]\nType=oneshot\nExecStart=/usr/local/sbin/hellforge-miroir\n' > /etc/systemd/system/hellforge-miroir.service
  printf '[Unit]\nDescription=Miroir Git horaire\n[Timer]\nOnCalendar=hourly\nPersistent=true\n[Install]\nWantedBy=timers.target\n' > /etc/systemd/system/hellforge-miroir.timer
  systemctl daemon-reload; systemctl enable --now hellforge-miroir.timer >/dev/null
  systemctl start hellforge-miroir.service
  ls /srv/miroirs ;;
*) echo "Action inconnue" >&2; exit 1 ;;
esac
