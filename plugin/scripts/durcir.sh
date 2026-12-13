#!/usr/bin/env bash
# Durcit un VPS Ubuntu 24.04 neuf. Idempotent : peut être relancé sans risque.
# Usage (depuis l'ordinateur) :
#   ssh ubuntu@IP 'sudo bash -s -- <forge|site> <nom-hote> <admin> "<clé pub admin>" "<clé pub prestataire>" <fuseau> [ip-forge]' < durcir.sh
set -euo pipefail

ROLE=${1:?role forge|site}; HOTE=${2:?nom d hote}; ADMIN=${3:?compte admin}
CLE_ADMIN=${4:?cle publique admin}; CLE_PRESTA=${5:-}; FUSEAU=${6:-Europe/Paris}; IP_FORGE=${7:-}
[[ $ROLE == forge || $ROLE == site ]] || { echo "Rôle inconnu : $ROLE" >&2; exit 1; }
[[ $EUID -eq 0 ]] || { echo "À lancer avec sudo" >&2; exit 1; }
export DEBIAN_FRONTEND=noninteractive

etape() { echo; echo "==> $*"; }

etape "Nom du serveur et fuseau horaire"
hostnamectl set-hostname "$HOTE"
timedatectl set-timezone "$FUSEAU"

etape "Mises à jour et paquets de base"
apt-get update -q
apt-get -yq -o Dpkg::Options::=--force-confold upgrade
apt-get -yq install ufw fail2ban unattended-upgrades curl git jq restic tmux rsync ca-certificates gnupg lynis

etape "Comptes nominatifs (connexion par clé uniquement)"
creer_compte() {
  local u=$1 cle=$2
  id "$u" &>/dev/null || adduser --disabled-password --gecos "" "$u" >/dev/null
  usermod -aG sudo "$u"
  install -d -m 700 -o "$u" -g "$u" "/home/$u/.ssh"
  touch "/home/$u/.ssh/authorized_keys"
  grep -qxF "$cle" "/home/$u/.ssh/authorized_keys" || echo "$cle" >> "/home/$u/.ssh/authorized_keys"
  chown "$u:$u" "/home/$u/.ssh/authorized_keys"; chmod 600 "/home/$u/.ssh/authorized_keys"
  # Pas de mot de passe sur ces comptes : sudo sans mot de passe, l'accès repose sur la clé.
  echo "$u ALL=(ALL) NOPASSWD:ALL" > "/etc/sudoers.d/90-$u"; chmod 440 "/etc/sudoers.d/90-$u"
  echo "   compte $u prêt"
}
creer_compte "$ADMIN" "$CLE_ADMIN"
if [[ $CLE_PRESTA == ssh-* ]]; then creer_compte prestataire "$CLE_PRESTA"; else echo "   (pas de clé prestataire fournie : compte prestataire non créé)"; fi

etape "SSH : clé obligatoire, root interdit"
cat > /etc/ssh/sshd_config.d/00-hellforge.conf <<CONF
PermitRootLogin no
PasswordAuthentication no
KbdInteractiveAuthentication no
PubkeyAuthentication yes
MaxAuthTries 3
X11Forwarding no
CONF
sshd -t
systemctl reload ssh

etape "Pare-feu"
ufw default deny incoming >/dev/null
ufw default allow outgoing >/dev/null
ufw allow OpenSSH >/dev/null
ufw allow 80/tcp >/dev/null
ufw allow 443/tcp >/dev/null
ufw allow 443/udp >/dev/null
if [[ $ROLE == site && -n $IP_FORGE ]]; then
  ufw allow from "$IP_FORGE" to any port 9100 proto tcp >/dev/null   # métriques lues par la Forge
fi
ufw --force enable >/dev/null
ufw status | sed 's/^/   /'

etape "Anti-intrusion (fail2ban)"
cat > /etc/fail2ban/jail.d/hellforge.local <<CONF
[sshd]
enabled = true
maxretry = 5
bantime = 1h
CONF
systemctl enable --now fail2ban >/dev/null
systemctl restart fail2ban

etape "Mises à jour de sécurité automatiques (redémarrage la nuit si nécessaire)"
cat > /etc/apt/apt.conf.d/20auto-upgrades <<CONF
APT::Periodic::Update-Package-Lists "1";
APT::Periodic::Unattended-Upgrade "1";
CONF
cat > /etc/apt/apt.conf.d/52hellforge-upgrades <<CONF
Unattended-Upgrade::Automatic-Reboot "true";
Unattended-Upgrade::Automatic-Reboot-Time "03:30";
CONF

etape "Docker"
if ! command -v docker >/dev/null; then
  install -m 0755 -d /etc/apt/keyrings
  curl -fsSL https://download.docker.com/linux/ubuntu/gpg -o /etc/apt/keyrings/docker.asc
  chmod a+r /etc/apt/keyrings/docker.asc
  echo "deb [arch=$(dpkg --print-architecture) signed-by=/etc/apt/keyrings/docker.asc] https://download.docker.com/linux/ubuntu $(. /etc/os-release && echo "$VERSION_CODENAME") stable" > /etc/apt/sources.list.d/docker.list
  apt-get update -q
  apt-get -yq install docker-ce docker-ce-cli containerd.io docker-buildx-plugin docker-compose-plugin
fi
install -d /etc/docker
[[ -f /etc/docker/daemon.json ]] || { cat > /etc/docker/daemon.json <<CONF
{
  "log-driver": "json-file",
  "log-opts": { "max-size": "10m", "max-file": "3" },
  "live-restore": true,
  "no-new-privileges": true,
  "userland-proxy": false
}
CONF
systemctl restart docker; }
usermod -aG docker "$ADMIN"
docker --version | sed 's/^/   /'

etape "Terminé : $HOTE ($ROLE) est durci."
