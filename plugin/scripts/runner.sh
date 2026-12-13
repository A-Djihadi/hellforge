#!/usr/bin/env bash
# Installe un runner GitHub Actions auto-hébergé sur la Forge (builds, tests, déploiements, Claude Code en CI).
# Le jeton d'inscription (valable 1 h) est lu sur l'entrée standard : il n'apparaît jamais à l'écran.
# Usage : gh api -X POST orgs/<orga>/actions/runners/registration-token --jq .token \
#           | ssh forge 'sudo bash -s -- <orga> <nom>' < runner.sh     (voir la skill : le script est envoyé à part)
set -euo pipefail
[[ $EUID -eq 0 ]] || { echo "À lancer avec sudo" >&2; exit 1; }
ORGA=${1:?orga}; NOM=${2:-forge}; JETON_FICHIER=${3:-/tmp/runner-jeton}
[[ -s $JETON_FICHIER ]] || { echo "Jeton absent ($JETON_FICHIER)" >&2; exit 1; }
id runner &>/dev/null || adduser --disabled-password --gecos "" runner >/dev/null
usermod -aG docker runner   # le runner lance des conteneurs : la Forge lui est dédiée, c'est assumé
D=/home/runner/actions-runner
if [[ ! -f $D/.runner ]]; then
  VERSION=$(curl -fsSL https://api.github.com/repos/actions/runner/releases/latest | jq -r .tag_name | sed 's/^v//')
  install -d -o runner -g runner "$D"
  curl -fsSL -o /tmp/runner.tgz "https://github.com/actions/runner/releases/download/v${VERSION}/actions-runner-linux-x64-${VERSION}.tar.gz"
  tar -xzf /tmp/runner.tgz -C "$D" && chown -R runner:runner "$D" && rm /tmp/runner.tgz
  "$D/bin/installdependencies.sh" >/dev/null
  sudo -u runner "$D/config.sh" --unattended --url "https://github.com/$ORGA" --token "$(cat "$JETON_FICHIER")" \
       --name "$NOM" --labels "forge" --work _work --replace
  (cd "$D" && ./svc.sh install runner >/dev/null && ./svc.sh start >/dev/null)
fi
install -d /opt/forge/recettes && chown runner /opt/forge/recettes
shred -u "$JETON_FICHIER" 2>/dev/null || rm -f "$JETON_FICHIER"
# Clé de déploiement : le runner se connecte au serveur Site avec le compte « deploiement »
[[ -f /home/runner/.ssh/deploiement_ed25519 ]] || sudo -u runner bash -c 'mkdir -p ~/.ssh && chmod 700 ~/.ssh && ssh-keygen -q -t ed25519 -N "" -C "runner@forge" -f ~/.ssh/deploiement_ed25519'
echo "Runner $NOM installé. Clé publique de déploiement :"
cat /home/runner/.ssh/deploiement_ed25519.pub
