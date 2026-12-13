#!/usr/bin/env bash
# Pilotage par téléphone : Claude Code en mode serveur Remote Control sur la Forge.
#   installer <admin> <dossier-projet> : installe Claude Code et le service (la connexion /login se fait à la main, une fois)
#   demarrer                           : active le service une fois la connexion faite
set -euo pipefail
[[ $EUID -eq 0 ]] || { echo "À lancer avec sudo" >&2; exit 1; }
case ${1:?action} in
installer)
  ADMIN=${2:?admin}; PROJET=${3:?dossier}
  sudo -u "$ADMIN" bash -c 'command -v claude >/dev/null || ~/.local/bin/claude --version >/dev/null 2>&1 || curl -fsSL https://claude.ai/install.sh | bash'
  command -v gh >/dev/null || {
    curl -fsSL https://cli.github.com/packages/githubcli-archive-keyring.gpg -o /etc/apt/keyrings/githubcli.gpg
    echo "deb [arch=$(dpkg --print-architecture) signed-by=/etc/apt/keyrings/githubcli.gpg] https://cli.github.com/packages stable main" > /etc/apt/sources.list.d/github-cli.list
    apt-get update -q && apt-get -yq install gh; }
  cat > /etc/systemd/system/hellforge-pilotage.service <<UNIT
[Unit]
Description=Pilotage de la Forge par téléphone (Claude Code Remote Control)
After=network-online.target
Wants=network-online.target

[Service]
Type=forking
User=$ADMIN
WorkingDirectory=$PROJET
Environment=PATH=/home/$ADMIN/.local/bin:/usr/local/bin:/usr/bin:/bin
ExecStart=/usr/bin/tmux new-session -d -s pilotage "claude remote-control --spawn worktree"
ExecStop=/usr/bin/tmux kill-session -t pilotage
Restart=on-failure
RestartSec=60

[Install]
WantedBy=multi-user.target
UNIT
  systemctl daemon-reload
  echo "Claude Code installé pour $ADMIN. Étape manuelle suivante : se connecter (voir le guide)." ;;
demarrer)
  systemctl enable --now hellforge-pilotage
  sleep 5; systemctl is-active hellforge-pilotage ;;
*) echo "Action inconnue" >&2; exit 1 ;;
esac
