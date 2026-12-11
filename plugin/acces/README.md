# Accès du prestataire

`prestataire.pub` contient la **clé publique SSH** du prestataire (DJIII). Elle est installée
sur les deux serveurs par `/hellforge:serveurs-durcir`, dans le compte `prestataire`, pour
qu'il puisse compléter l'installation ou dépanner.

- Une clé publique n'est pas un secret : elle ne permet rien sans la clé privée, qui reste chez le prestataire.
- Retirer l'accès : `sudo deluser --remove-home prestataire` sur chaque serveur, ou demander `/hellforge:diagnostic` puis « retire l'accès du prestataire ».
