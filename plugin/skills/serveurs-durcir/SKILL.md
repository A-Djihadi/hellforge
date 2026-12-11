---
name: serveurs-durcir
description: Étape 2 de l'installation HellForge. Sécurise les deux VPS (comptes par clé, root interdit, pare-feu, anti-intrusion, mises à jour automatiques, Docker) puis ferme le compte ubuntu d'OVH. À utiliser pour « sécuriser les serveurs », « étape 2 », ou sur un VPS neuf de remplacement.
---

# Étape 2 : sécuriser les deux serveurs

Mêmes règles que l'étape 1 : français simple, aucun secret dans la conversation, rien d'irréversible sans accord.
Lis `~/forge-vulcain/instance/config.env`. Le script est `../../scripts/durcir.sh` (par rapport au dossier de cette skill).

## Déroulé, serveur par serveur (Forge d'abord, puis Site)
1. Annonce : « Je sécurise le serveur Forge. Cela prend environ 5 minutes. »
2. Lance, depuis le dossier de cette skill :
```bash
CLE_ADMIN=$(cat ~/.ssh/levelup_ed25519.pub)
CLE_PRESTA=$(grep '^ssh-' ../../acces/prestataire.pub || true)
ssh -i ~/.ssh/levelup_ed25519 ubuntu@$IP_FORGE \
  "sudo bash -s -- forge forge \"$ADMIN\" \"$CLE_ADMIN\" \"$CLE_PRESTA\" $FUSEAU" < ../../scripts/durcir.sh
```
   Pour le Site : rôle `site`, nom `site`, et ajoute `$IP_FORGE` en dernier argument (pour que la Forge lise ses mesures).
3. **Vérifie la nouvelle connexion avant de fermer l'ancienne** : `ssh forge 'whoami && sudo -n true && echo OK'`.
4. Seulement si c'est OK : `ssh forge 'sudo bash -s' < ../../scripts/verrouiller-ubuntu.sh`.
   Si ce n'est pas OK : ne verrouille rien, montre l'erreur et propose `/hellforge:diagnostic` ou l'aide du prestataire.

## Ce que tu expliques à la fin (en clair)
- Connexion uniquement avec la clé de l'ordinateur ; le compte root et les mots de passe sont désactivés.
- Pare-feu : seuls le web (80/443) et SSH sont ouverts.
- Les tentatives d'intrusion répétées sont bloquées automatiquement.
- Les mises à jour de sécurité s'installent seules, avec un redémarrage éventuel à 3 h 30.
Propose l'étape 3 : `/hellforge:forge-installer`.
