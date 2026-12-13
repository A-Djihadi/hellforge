---
name: recette
description: Déployer, lister ou arrêter un environnement de recette sur la Forge HellForge pour essayer une évolution avant la mise en production. À utiliser pour « je veux voir avant la prod », « mettre en recette », « environnements de test », ou après une PR prête.
---

# Recette sur la Forge

Une recette est une copie temporaire de l'application, avec les modifications d'une PR, sur `https://<dépôt>-pr<n>.recette.<domaine>` (protégée par le mot de passe du portail). Elle s'arrête à la fermeture de la PR, ou seule après 72 h. Elle n'a **pas** accès aux données de production.

- **Mettre en recette** : `gh pr edit <n> --repo $ORGA_GITHUB/<depot> --add-label recette`, puis attends le commentaire avec le lien (`gh pr view <n> --comments`).
- **Mettre à jour** : chaque nouveau commit sur la PR redéploie la recette.
- **Lister** : `ssh forge "docker ps --filter label=hellforge.recette --format '{{.Label \"com.docker.compose.project\"}} {{.Status}}'"`.
- **Arrêter** : retirer l'étiquette ne suffit pas ; ferme ou fusionne la PR, ou demande l'accord puis `ssh forge 'sudo /usr/local/sbin/hellforge-menage-recettes'` pour les plus anciennes.

Si la recette ne démarre pas : lis le journal du workflow « Recette » (`gh run list --workflow Recette --repo …` puis `gh run view --log-failed`), explique la cause en clair et propose une correction par PR.
