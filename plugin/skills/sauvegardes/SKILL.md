---
name: sauvegardes
description: Étape 4 de l'installation HellForge. Met en place les sauvegardes chiffrées croisées (le Site vers la Forge, la Forge vers le Site) et la copie horaire du code GitHub sur la Forge. À utiliser pour « les sauvegardes », « étape 4 », ou pour ajouter un dépôt au miroir.
---

# Étape 4 : sauvegardes croisées et copie du code

Règles habituelles. Script : `../../scripts/sauvegardes.sh` et `../../scripts/miroir.sh`.
Principe à expliquer : chaque serveur garde une copie **chiffrée** de l'autre, chaque nuit. Une troisième copie hors OVH est possible plus tard (option).

## A. Mot de passe des sauvegardes sur les deux serveurs (sans l'afficher)
Le mot de passe est déjà sur la Forge. On le copie de serveur à serveur ; il ne s'affiche jamais :
```bash
ssh forge 'sudo cat /opt/forge/.secrets/restic-mdp' | ssh forge 'sudo install -m 600 /dev/stdin /root/.restic-mdp'
ssh forge 'sudo cat /opt/forge/.secrets/restic-mdp' | ssh site  'sudo install -m 600 /dev/stdin /root/.restic-mdp'
```

## B. Préparer les récepteurs et les clés
```bash
for h in forge site; do ssh $h 'sudo bash -s -- recepteur' < scripts/sauvegardes.sh; done
CLE_SITE=$(ssh site 'sudo bash -s -- cle-emetteur' < scripts/sauvegardes.sh)
CLE_FORGE=$(ssh forge 'sudo bash -s -- cle-emetteur' < scripts/sauvegardes.sh)
ssh forge "sudo bash -s -- autoriser \"$CLE_SITE\"" < scripts/sauvegardes.sh
ssh site  "sudo bash -s -- autoriser \"$CLE_FORGE\"" < scripts/sauvegardes.sh
```

## C. Programmer les sauvegardes (et lancer la première)
```bash
ssh site  "sudo bash -s -- emetteur $IP_FORGE site /opt/site" < scripts/sauvegardes.sh
ssh forge "sudo bash -s -- emetteur $IP_SITE forge /opt/forge /srv/miroirs" < scripts/sauvegardes.sh
```
Chaque commande doit se terminer par la liste d'une sauvegarde (« snapshot »). Sinon, montre l'erreur et propose `/hellforge:diagnostic`.

## D. Copie du code GitHub sur la Forge
```bash
CLE=$(ssh forge 'sudo bash -s -- cle' < scripts/miroir.sh)
for d in $DEPOTS_MIROIR; do gh repo deploy-key add - --repo $ORGA_GITHUB/$d --title "Miroir Forge" <<< "$CLE"; done
ssh forge "sudo bash -s -- installer $ORGA_GITHUB $DEPOTS_MIROIR" < scripts/miroir.sh
```
Pour ajouter un dépôt plus tard : l'ajouter à `DEPOTS_MIROIR` dans config.env, ajouter la deploy key, relancer `installer`.

Fin : explique où voir l'état (portail : « Sauvegarde », « Copie du code ») et propose `/hellforge:runner-github`.
