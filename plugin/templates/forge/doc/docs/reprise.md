# Reprise

**But** : pouvoir reconstruire le site depuis la Forge seule, sans dépendre de personne.

Ce qu'il faut : l'accès au compte OVH, le coffre (mot de passe des sauvegardes), et la Forge.

1. Commander un nouveau VPS chez OVH (même modèle), Ubuntu 24.04.
2. Dans Claude Code : `/hellforge:serveurs-durcir` sur le nouveau serveur, puis `/hellforge:reprise-test` en mode « restaurer vers le nouveau serveur ».
3. Mettre à jour la zone DNS vers la nouvelle adresse.

Un test sans risque (restauration sur la Forge, sans toucher au site) est fait chaque trimestre : `/hellforge:reprise-test`.
