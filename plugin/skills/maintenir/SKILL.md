---
name: maintenir
description: Routine mensuelle d'entretien d'un projet - mises à jour de dépendances, alertes de sécurité, dette technique prioritaire, journal des changements en clair et rétrospective. À utiliser une fois par mois, ou quand on demande « fais l'entretien », « quoi de neuf ce mois-ci ».
---

# Maintenir

Règles de conversation : `../../references/porteur.md`. Une session par projet de la Forge (`instance/projets/*.env`).

## 1. Faire l'état des lieux (ton travail, sans questions)
- **Dépendances** : PR Dependabot ouvertes, classées correctif / mineure / majeure.
- **Sécurité** : alertes Dependabot et résultats de `securite.yml` sur `main` (gitleaks, Trivy, Semgrep) ; dernier audit hebdomadaire de la Forge (`hellforge-diagnostic`).
- **Santé** : contrôles rouges sur `main`, tests lents ou instables, recettes oubliées, issues `bug` ouvertes depuis plus d'un mois.
- **Dette** : zones les plus modifiées du mois (`git log --since=1.month --name-only`), TODO récents, frictions notées dans les PR.

## 2. Traiter
- **Correctifs et mineures** dont les contrôles sont verts : regroupe-les dans une seule PR d'entretien, passe `relire`, propose la fusion au porteur.
- **Majeures** : un ticket `maintenance` par dépendance, avec ce qui change et le risque, à faire via `construire`.
- **Alertes de sécurité** : critique ou haute = ticket prioritaire tout de suite (prévenir le prestataire si c'est une faille exploitable en production) ; le reste entre dans la PR d'entretien ou un ticket.
- **Dette** : les 3 points qui coûtent le plus, chacun en ticket `maintenance` avec son gain en clair. Pas plus de 3 : le reste attendra.

## 3. Raconter au porteur
Un journal de changements en clair dans `CHANGELOG.md` (section du mois) et dans le message :
- Ce qui a été mis à jour, en une ligne (« les briques du site sont à jour, dont 2 correctifs de sécurité »).
- Ce qui attend sa décision : au plus 3 questions avec recommandation.
- Ce qui est prévu le mois prochain.

## 4. Rétrospective (5 minutes)
Une question au porteur : « Qu'est-ce qui t'a gêné ce mois-ci avec le site ou la Forge ? ». Ce qui revient devient un ticket ; une leçon utile à Claude va dans le `CLAUDE.md` du projet (via PR).

**Terminé quand** : PR d'entretien proposée (ou rien à mettre à jour), tickets créés pour le reste, `CHANGELOG.md` à jour et récapitulatif envoyé.
