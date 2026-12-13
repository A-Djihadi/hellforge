---
name: demarrer
description: Étape 1 de l'installation d'une Forge HellForge. Vérifie les outils de l'ordinateur, copie le kit dans l'organisation GitHub du client, remplit instance/config.env, crée la clé SSH et guide les réglages OVH (réinstallation avec la clé, DNS, accès du prestataire). À utiliser quand le porteur dit « on commence », « étape 1 » ou lance /hellforge:demarrer.
---

# Étape 1 : préparer l'ordinateur et les comptes

Tu accompagnes une personne **non technique**. Règles pour toute la séance :
- Français simple, une action à la fois, et tu dis ce que tu fais avant de le faire.
- **Aucun secret dans la conversation** : ni mot de passe, ni jeton, ni clé privée. Si la personne en colle un, dis-lui de le changer et ne le réutilise pas.
- Ce qui se fait dans un site web (OVH, GitHub, claude.ai) : tu donnes le chemin exact des menus et tu attends qu'elle confirme « c'est fait ».
- Tu ne supprimes rien et ne réinstalles rien sans une confirmation explicite.

## 1. Outils de l'ordinateur
Vérifie et, si besoin, propose d'installer : `git`, `ssh`, `gh` (GitHub CLI).
- Windows : `winget install --id Git.Git -e`, `winget install --id GitHub.cli -e` (ssh est fourni par Windows).
- macOS : `brew install git gh` (si Homebrew manque, guide l'installation depuis brew.sh).
Puis `gh auth login` : demande-lui de le lancer **elle-même** dans un terminal (navigateur, compte GitHub de la société).

## 2. Copier le kit dans l'organisation de la société
La société possède sa propre copie (sa Forge lui appartient). Demande le nom de l'organisation GitHub.
```bash
gh repo create <orga>/forge-vulcain --private --description "Forge de la société (copie du kit HellForge)"
git clone --bare https://github.com/A-Djihadi/hellforge.git /tmp/kit.git
git -C /tmp/kit.git push --mirror https://github.com/<orga>/forge-vulcain.git
rm -rf /tmp/kit.git
gh repo clone <orga>/forge-vulcain ~/forge-vulcain
```
Si l'accès au dépôt du kit est refusé : le prestataire doit d'abord inviter le compte GitHub de la personne. Arrête-toi et dis-le.
Ensuite, le kit doit venir de **sa** copie et non plus du dépôt du prestataire. Dis-lui de taper ces commandes dans Claude Code (tu ne peux pas les lancer toi-même), puis de relancer Claude Code :
`/plugin marketplace remove hellforge`, `/plugin marketplace add ~/forge-vulcain`, `/plugin install hellforge@hellforge`.

## 3. Remplir `instance/config.env`
Pose les questions une par une, écris les réponses dans `~/forge-vulcain/instance/config.env` :
organisation GitHub, nom de la Forge, domaine, adresse IPv4 de chaque VPS (espace client OVH › Bare Metal Cloud › VPS › le serveur › « IPv4 »).
`DOMAINE_SITE` : garde `preprod.<domaine>` tant que le site actuel doit rester en ligne. Commit et push.

## 4. Clé SSH de l'ordinateur
```bash
ssh-keygen -t ed25519 -C "levelup@ordinateur" -f ~/.ssh/levelup_ed25519 -N ""
cat ~/.ssh/levelup_ed25519.pub
```
Explique : la clé publique peut être montrée, la clé privée ne quitte jamais l'ordinateur (et doit être sauvegardée dans le coffre plus tard).
Ajoute dans `~/.ssh/config` deux entrées `forge` et `site` (HostName = IP, User = admin de config.env, IdentityFile = la clé).

## 5. Réinstaller les deux VPS avec la clé (OVH)
Les serveurs sont neufs : on les réinstalle proprement avec la clé. Guide-la, pour **chaque** VPS :
espace client OVH › Bare Metal Cloud › VPS › le serveur › « Réinstaller mon VPS » › Ubuntu 24.04 › coller la clé publique › confirmer.
Attends sa confirmation, puis teste `ssh -i ~/.ssh/levelup_ed25519 ubuntu@<ip> true` (patiente quelques minutes si refusé).

## 6. Zone DNS (OVH)
Espace client › Noms de domaine › le domaine › Zone DNS › « Ajouter une entrée » › A. Crée :
| Sous-domaine | Cible |
|---|---|
| forge, coffre, suivi, doc, alertes | IP de la Forge |
| *.recette (entrée « joker ») | IP de la Forge |
| preprod (ou la valeur de DOMAINE_SITE) | IP du Site |
Ne touche pas aux entrées existantes du domaine principal. Vérifie ensuite avec `nslookup forge.<domaine>`.

## 7. Accès du prestataire (pour compléter et dépanner)
- GitHub : organisation › People › Invite member › compte du prestataire, rôle Member.
- OVH : Identités et accès (IAM) › Utilisateurs › créer un utilisateur pour le prestataire, avec une politique limitée aux 2 VPS et à la zone DNS. Pas de facturation.
- Serveurs : automatique à l'étape 2 (clé publique dans `plugin/acces/prestataire.pub`).
Si `prestataire.pub` contient encore « REMPLACER », signale-le : l'étape 2 se fera sans compte prestataire.

## Fin d'étape
Récapitule ce qui est fait en 5 lignes et propose l'étape 2 : `/hellforge:serveurs-durcir`.
