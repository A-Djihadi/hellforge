# Une Forge, plusieurs projets, recette sur la Forge

Statut : accepté (DJIII, 11/12/2026).

La Forge sert tous les projets du client (site, applis futures). Chaque projet est un dépôt GitHub de l'organisation, déclaré dans `instance/projets/<nom>.env` et branché par `/hellforge:projet-ajouter` : workflows communs, protection de `main`, Dependabot, CLAUDE.md du projet.

Cycle d'un changement : issue → PR → contrôles (Vérification, Sécurité) sur la Forge → **recette** sur la Forge (étiquette `recette`, `https://<dépôt>-pr<n>.recette.<domaine>`, entrée DNS joker `*.recette`) → fusion → **déploiement en production après approbation du porteur** (environnement GitHub `production`).

## Conséquences
- Les recettes sont éphémères (fermeture de la PR ou 72 h), limitées à 1 Go et 1 cœur chacune, sans données de production.
- Convention imposée aux projets : `compose.yml` avec un service `app` sur `APP_PORT`, sans port publié ; les reverse proxies (Forge, prod) s'y branchent par réseau Docker.
- Le serveur de prod peut héberger plusieurs projets (`/opt/projets/<dépôt>`, un fichier Caddy par projet).
