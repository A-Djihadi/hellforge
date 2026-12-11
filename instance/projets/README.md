# Projets de la Forge

Un fichier `<nom>.env` par projet (application) suivi par la Forge. Aucun secret.
La skill `/hellforge:projet-ajouter` crée le fichier et branche le dépôt.

Exemple (`leqgimmo.env`) :
```
NOM="leqgimmo"
DEPOT="leqgimmo-site"            # dépôt GitHub dans l'organisation
SERVEUR_PROD="site"              # alias SSH du serveur de production
PROD_DOMAINE="leqgimmo.fr"       # adresse publique (après bascule DNS)
APP_PORT=3000
```
