---
name: diagnostic
description: Diagnostic en lecture seule de la Forge et du serveur Site HellForge, avec un compte rendu en français clair, et la check-list finale de l'installation. À utiliser pour « diagnostic », « est-ce que tout va bien », après une alerte, ou par le prestataire pour dépanner.
---

# Diagnostic (lecture seule)

Ne modifie rien pendant un diagnostic. N'affiche aucun secret.

```bash
ssh forge 'bash -s' < scripts/diagnostic.sh
ssh site  'bash -s' < scripts/diagnostic.sh
```
(Sur la Forge elle-même, par exemple depuis le téléphone : `hellforge-diagnostic` et `ssh site hellforge-diagnostic` si l'accès existe.)

## Compte rendu à donner
1. Une phrase : « Tout va bien » ou « N points à regarder ».
2. Pour chaque point : ce que ça veut dire en clair, si c'est grave, et l'action proposée.
3. Si une action modifie quelque chose (redémarrer un service, libérer de l'espace), **demande l'accord** avant.
4. Si c'est hors de portée (panne OVH, compte bloqué) : propose un message prêt à envoyer au prestataire avec le compte rendu.

## Check-list finale de l'installation
Coche avec la personne :
- [ ] Connexion par clé aux deux serveurs, compte ubuntu fermé
- [ ] Compte prestataire présent (dépannage)
- [ ] Portail, coffre, doc, suivi, alertes en HTTPS
- [ ] Compte du coffre créé, inscriptions fermées, accès générés rangés puis effacés
- [ ] Alerte de test reçue sur le téléphone
- [ ] Sauvegardes croisées : une sauvegarde de chaque côté
- [ ] Copie du code GitHub sur la Forge
- [ ] Runner « forge » en ligne, Claude répond à @claude, `main` protégée
- [ ] Pilotage par téléphone actif
- [ ] Test de reprise réussi et noté dans la doc
