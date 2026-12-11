---
name: projet-ajouter
description: Brancher un projet (une application et son dépôt GitHub) sur la Forge HellForge - copie du code, contrôles et sécurité, recette sur la Forge, déploiement validé vers la prod, Claude dans GitHub. À utiliser pour « ajouter un projet », « nouveau site », « nouvelle appli », ou pour remettre aux normes un dépôt existant.
---

# Brancher un projet sur la Forge

La Forge suit plusieurs projets. Chaque projet = un dépôt GitHub de l'organisation, un fichier `instance/projets/<nom>.env`, une recette sur la Forge et une production sur un serveur de prod (le Site par défaut).
Règles habituelles : français simple, aucun secret dans la conversation, une PR pour chaque changement de dépôt.

## 1. Décrire le projet
Demande : nom court, dépôt (existant ou à créer), adresse publique, serveur de prod (`site` par défaut). Crée le dépôt si besoin :
`gh repo create $ORGA_GITHUB/<depot> --private`. Écris `instance/projets/<nom>.env` (voir l'exemple du README), commit, push.

## 2. Mettre le dépôt aux normes (par une PR dans le dépôt du projet)
Copie depuis `../../templates/projet/` (sans écraser un fichier existant sans le montrer) :
`.github/workflows/{verifier,securite,recette,deployer,claude}.yml`, `.github/dependabot.yml`, `.github/pull_request_template.md`, `CLAUDE.md`.
Ouvre la PR, explique-la en 3 lignes. Après fusion par la personne :

## 3. Réglages GitHub du dépôt
```bash
R=$ORGA_GITHUB/<depot>
gh variable set PROD_HOTE    --repo $R --body "<IP du serveur de prod>"
gh variable set PROD_DOMAINE --repo $R --body "<adresse publique>"
gh variable set APP_PORT     --repo $R --body "3000"
gh label create recette --repo $R --color 0b7470 --description "Déployer cette PR en recette sur la Forge" || true
# Protection de main : PR obligatoire, contrôles verts
gh api -X PUT repos/$R/branches/main/protection --input - <<'JSON'
{"required_status_checks":{"strict":true,"contexts":["verifier","securite"]},
 "enforce_admins":false,"required_pull_request_reviews":{"required_approving_review_count":0},
 "restrictions":null,"allow_force_pushes":false,"allow_deletions":false}
JSON
# Environnement production : la mise en ligne attend l'accord du porteur
ID=$(gh api user --jq .id)
gh api -X PUT repos/$R/environments/production --input - <<JSON
{"reviewers":[{"type":"User","id":$ID}],"deployment_branch_policy":{"protected_branches":true,"custom_branch_policies":false}}
JSON
gh api -X PUT repos/$R/vulnerability-alerts
gh api -X PUT repos/$R/automated-security-fixes
```
Si le plan GitHub refuse une protection (dépôt privé en offre gratuite), dis-le simplement : les contrôles tournent quand même, mais la fusion n'est pas bloquée ; propose l'offre GitHub Team ou un dépôt dédié.

## 4. Copie du code sur la Forge
Ajoute le dépôt à `DEPOTS_MIROIR` (config.env), la clé du miroir en deploy key, puis relance l'installation du miroir (voir `/hellforge:sauvegardes`, partie D).

## 5. Expliquer à la personne (en clair)
- Une demande devient une PR ; les contrôles et la sécurité tournent seuls sur la Forge.
- Pour essayer avant la prod : étiquette « recette » sur la PR, un lien arrive en commentaire.
- La mise en ligne attend son accord : notification de l'appli GitHub › « Approve and deploy ».
Test final : une issue « @claude présente-toi » reçoit une réponse.
