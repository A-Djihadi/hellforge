---
name: pilotage-telephone
description: Étape 6 de l'installation HellForge. Installe Claude Code sur la Forge en mode serveur Remote Control, pour piloter la Forge depuis l'appli Claude du téléphone (demander, vérifier, valider). À utiliser pour « piloter depuis le téléphone », « étape 6 », ou si le pilotage ne répond plus.
---

# Étape 6 : piloter la Forge depuis le téléphone

Explique : « Claude travaillera directement sur votre Forge. Depuis l'appli Claude du téléphone, vous lui parlez comme ici ; il vous demandera votre accord avant chaque action sensible. »
Prérequis : abonnement **Claude Pro** au nom de la société (Remote Control ne marche pas avec une clé API).

## A. Installer
```bash
ssh forge "sudo -u $ADMIN gh repo clone $ORGA_GITHUB/forge-vulcain /home/$ADMIN/forge-vulcain || true"
ssh forge "sudo bash -s -- installer $ADMIN /home/$ADMIN/forge-vulcain" < scripts/pilotage.sh
```
(Le clonage demande que `gh` soit connecté sur la Forge : voir B.)

## B. Connexion, une seule fois (la personne le fait elle-même, 5 minutes)
Elle ouvre un terminal **séparé** et tape :
```
ssh forge
gh auth login            # GitHub.com › HTTPS › navigateur : ouvrir le lien affiché et saisir le code
cd ~/forge-vulcain
claude                   # puis /login › compte claude.ai de la société › ouvrir le lien › coller le code
                         # accepter de faire confiance au dossier
/plugin marketplace add ~/forge-vulcain
/plugin install hellforge@hellforge
/exit
exit
```
Puis tu actives le service : `ssh forge 'sudo bash -s -- demarrer' < scripts/pilotage.sh` (doit afficher `active`).

Accès de la Forge au Site (pour qu'un diagnostic lancé depuis le téléphone voie les deux serveurs) :
```bash
CLE=$(ssh forge "sudo -u $ADMIN bash -c '[ -f ~/.ssh/id_ed25519 ] || ssh-keygen -q -t ed25519 -N \"\" -f ~/.ssh/id_ed25519; cat ~/.ssh/id_ed25519.pub'")
ssh site "echo '$CLE' >> ~/.ssh/authorized_keys"
ssh forge "sudo -u $ADMIN bash -c 'printf \"Host site\n  HostName $IP_SITE\n  User $ADMIN\n\" >> ~/.ssh/config'"
```

## C. Sur le téléphone
Appli Claude › Code : une session de la Forge apparaît (nom de la machine `forge`). Premier test : « fais le diagnostic de la Forge ».
Conseil sécurité : activer « Require trusted devices » dans les réglages du compte claude.ai.

Fin : propose `/hellforge:reprise-test`, puis la check-list finale avec `/hellforge:diagnostic`.
