#!/usr/bin/env bash
# À lancer UNIQUEMENT après avoir vérifié que la connexion avec le compte admin fonctionne.
# Ferme le compte « ubuntu » créé par OVH.
set -euo pipefail
[[ $EUID -eq 0 ]] || { echo "À lancer avec sudo" >&2; exit 1; }
if id ubuntu &>/dev/null; then
  passwd -l ubuntu >/dev/null
  : > /home/ubuntu/.ssh/authorized_keys 2>/dev/null || true
  rm -f /etc/sudoers.d/90-cloud-init-users
  echo "Compte ubuntu verrouillé."
else
  echo "Pas de compte ubuntu : rien à faire."
fi
