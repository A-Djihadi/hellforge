#!/usr/bin/env bash
# Sauvegardes croisées chiffrées (restic) entre les deux serveurs.
#   recepteur                       : crée le compte « sauvegarde » (SFTP enfermé dans /srv/sauvegardes)
#   cle-emetteur                    : crée (si besoin) et affiche la clé PUBLIQUE de root pour les envois
#   autoriser "<clé pub>"           : sur le récepteur, autorise cette clé
#   emetteur <hote> <nom> <chemins…>: programme une sauvegarde quotidienne vers <hote>:/<nom>
# Le mot de passe restic doit déjà être dans /root/.restic-mdp (copié depuis la Forge).
set -euo pipefail
[[ $EUID -eq 0 ]] || { echo "À lancer avec sudo" >&2; exit 1; }
ACTION=${1:?action}; shift

case $ACTION in
recepteur)
  id sauvegarde &>/dev/null || adduser --disabled-password --gecos "" --shell /usr/sbin/nologin sauvegarde >/dev/null
  install -d -m 755 -o root -g root /srv/sauvegardes
  install -d -m 700 -o sauvegarde -g sauvegarde /srv/sauvegardes/depots
  install -d -m 700 -o sauvegarde -g sauvegarde /home/sauvegarde/.ssh
  touch /home/sauvegarde/.ssh/authorized_keys; chown sauvegarde: /home/sauvegarde/.ssh/authorized_keys; chmod 600 /home/sauvegarde/.ssh/authorized_keys
  cat > /etc/ssh/sshd_config.d/10-sauvegarde.conf <<CONF
Match User sauvegarde
  ChrootDirectory /srv/sauvegardes
  ForceCommand internal-sftp
  AllowTcpForwarding no
  X11Forwarding no
CONF
  sshd -t && systemctl reload ssh
  echo "Récepteur prêt : /srv/sauvegardes/depots"
  ;;
cle-emetteur)
  [[ -f /root/.ssh/sauvegarde_ed25519 ]] || ssh-keygen -q -t ed25519 -N "" -C "sauvegarde@$(hostname)" -f /root/.ssh/sauvegarde_ed25519
  cat /root/.ssh/sauvegarde_ed25519.pub
  ;;
autoriser)
  CLE=${1:?cle publique}
  grep -qxF "$CLE" /home/sauvegarde/.ssh/authorized_keys || echo "$CLE" >> /home/sauvegarde/.ssh/authorized_keys
  echo "Clé autorisée."
  ;;
emetteur)
  HOTE=${1:?hote}; NOM=${2:?nom}; shift 2; CHEMINS=("$@")
  [[ -s /root/.restic-mdp ]] || { echo "Mot de passe restic absent (/root/.restic-mdp)" >&2; exit 1; }
  SFTP="ssh -i /root/.ssh/sauvegarde_ed25519 -o StrictHostKeyChecking=accept-new sauvegarde@$HOTE -s sftp"
  DEPOT="sftp:sauvegarde@$HOTE:/depots/$NOM"
  export RESTIC_PASSWORD_FILE=/root/.restic-mdp RESTIC_REPOSITORY=$DEPOT
  OPT=(-o "sftp.command=$SFTP")
  restic "${OPT[@]}" cat config >/dev/null 2>&1 || restic "${OPT[@]}" init
  cat > /usr/local/sbin/hellforge-sauvegarde <<SCRIPT
#!/usr/bin/env bash
set -euo pipefail
export RESTIC_PASSWORD_FILE=/root/.restic-mdp RESTIC_REPOSITORY=$DEPOT
OPT=(-o "sftp.command=$SFTP")
restic "\${OPT[@]}" backup --tag quotidienne ${CHEMINS[*]}
restic "\${OPT[@]}" forget --prune --keep-daily 7 --keep-weekly 4 --keep-monthly 6
restic "\${OPT[@]}" check --read-data-subset=2%
date -Is > /var/lib/hellforge-derniere-sauvegarde
SCRIPT
  chmod 700 /usr/local/sbin/hellforge-sauvegarde
  cat > /etc/systemd/system/hellforge-sauvegarde.service <<UNIT
[Unit]
Description=Sauvegarde chiffrée HellForge vers $HOTE
[Service]
Type=oneshot
ExecStart=/usr/local/sbin/hellforge-sauvegarde
UNIT
  cat > /etc/systemd/system/hellforge-sauvegarde.timer <<UNIT
[Unit]
Description=Sauvegarde quotidienne HellForge
[Timer]
OnCalendar=*-*-* 02:15
RandomizedDelaySec=20m
Persistent=true
[Install]
WantedBy=timers.target
UNIT
  systemctl daemon-reload
  systemctl enable --now hellforge-sauvegarde.timer >/dev/null
  systemctl start hellforge-sauvegarde.service
  restic "${OPT[@]}" snapshots --latest 1
  ;;
*) echo "Action inconnue : $ACTION" >&2; exit 1 ;;
esac
