# Règles pour Claude sur ce projet

Projet hébergé et contrôlé par la Forge de la société. Le porteur n'est pas développeur : explique en français simple ce que tu fais.

## Façon de travailler
1. Toute demande devient une **issue**, puis une **branche** et une **PR** courte et relisible. Jamais de modification directe sur `main` ni sur un serveur.
2. Une PR passe par les contrôles « Vérification » et « Sécurité » (sur la Forge). Ne désactive jamais un contrôle pour passer au vert.
3. Pour faire valider au porteur : ajoute l'étiquette `recette` ; le lien de l'environnement de recette arrive en commentaire.
4. La mise en production se fait à la fusion, après l'approbation du porteur dans GitHub (environnement `production`).

## Sécurité
- Aucun secret dans le code, les issues, les PR ou la conversation. Configuration sensible : variables d'environnement fournies par le serveur.
- Entrées utilisateur toujours validées côté serveur ; dépendances à jour (Dependabot) ; pas de dépendance non maintenue.
- Données personnelles (prospects) : le minimum nécessaire, jamais dans les journaux.

## Convention de déploiement
`compose.yml` à la racine avec un service `app` qui écoute sur le port `APP_PORT` (3000 par défaut). Pas de port publié : la Forge et le serveur de prod s'y branchent par leur reverse proxy.
