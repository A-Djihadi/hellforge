---
name: runner-github
description: Étape 5 de l'installation HellForge. Fait de la Forge la machine de build de la société - runner GitHub Actions auto-hébergé, Claude Code dans GitHub (@claude), contrôle des PR et déploiement vers le Site. À utiliser pour « les builds », « étape 5 », ou pour brancher un nouveau dépôt sur la Forge.
---

# Étape 5 : la Forge construit et déploie

Explique simplement : « Les vérifications, les constructions et les mises en ligne tournent sur votre Forge, pas chez un tiers. Claude peut aussi travailler directement dans GitHub quand on l'appelle avec @claude. »
Règles habituelles ; les jetons ne doivent jamais apparaître dans la conversation.

## A. Installer le runner (jeton transmis sans affichage)
```bash
scp scripts/runner.sh forge:/tmp/runner.sh
gh api -X POST orgs/$ORGA_GITHUB/actions/runners/registration-token --jq .token \
  | ssh forge 'umask 077; cat > /tmp/runner-jeton'
ssh forge "sudo bash /tmp/runner.sh $ORGA_GITHUB forge /tmp/runner-jeton"
```
Le script affiche à la fin une **clé publique de déploiement** : ajoute-la au compte `deploiement` du Site :
```bash
ssh site "echo '<clé publique>' | sudo tee -a /home/deploiement/.ssh/authorized_keys >/dev/null && sudo chown deploiement: /home/deploiement/.ssh/authorized_keys && sudo chmod 600 /home/deploiement/.ssh/authorized_keys"
gh variable set SITE_HOTE --org $ORGA_GITHUB --body "$IP_SITE" --visibility private
```
Réglage de sécurité (à faire par la personne, guide-la) : GitHub › organisation › Settings › Actions › Runner groups › Default : n'autoriser que les dépôts **privés** de la société.

## B. Claude dans GitHub
1. La personne installe l'appli Claude sur l'organisation : https://github.com/apps/claude (dépôts choisis).
2. Dans un terminal **séparé**, elle lance `claude setup-token` (connexion avec l'abonnement Pro de la société), puis
   `gh secret set CLAUDE_CODE_OAUTH_TOKEN --org $ORGA_GITHUB --visibility private` et colle le jeton quand on le lui demande. Tu ne vois jamais ce jeton.
3. Pour chaque dépôt applicatif, ajoute les modèles `templates/workflows/claude.yml` et `verifier.yml` (et `deployer.yml` pour le dépôt du site) dans `.github/workflows/`, par une PR.
4. Protège `main` : PR obligatoire et contrôle « Vérification » vert avant fusion (`gh api -X PUT repos/<orga>/<dépôt>/branches/main/protection …`, ou guide-la dans Settings › Branches).

Note à transmettre : l'usage de Claude dans GitHub consomme l'abonnement Pro de la société (limites d'usage partagées avec le téléphone).
Fin : test avec une issue « @claude dis bonjour » ; propose `/hellforge:pilotage-telephone`.
