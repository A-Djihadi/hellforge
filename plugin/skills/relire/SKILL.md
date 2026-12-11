---
name: relire
description: Relire une PR ou une branche sur trois axes - conforme au besoin, conforme aux règles du dépôt et sans mauvaises odeurs de code, sûre (OWASP) - puis rendre un verdict en clair pour le porteur. À utiliser avant toute fusion, ou quand on demande « est-ce que c'est bon ? ».
---

# Relire

Règles de conversation : `../../references/porteur.md`. Adapté de `code-review` (Matt Pocock, MIT).

## 1. Préparer
- Point de comparaison : la branche de base de la PR (sinon `main`). Diff : `git diff --merge-base <base>` + fichiers non suivis. S'il est vide ou si la référence n'existe pas, arrête-toi et dis-le.
- **Le besoin** : l'issue citée dans la PR (`Closes #n`) et sa fiche besoin ; sinon demande où il est écrit.
- **Les règles** : `CLAUDE.md`, `CONTRIBUTING.md`, glossaire, ADR, et tout document de conventions du dépôt.
- **Les contrôles** : état des contrôles de la PR (tests, lint, `securite.yml`). Un contrôle rouge est un point bloquant en soi.

## 2. Trois axes, relus séparément
Si tu peux lancer des sous-agents, un par axe avec un contexte neuf ; sinon un axe après l'autre sans mélanger.
1. **Besoin** : chaque critère d'acceptation est-il couvert et testé ? Y a-t-il du hors-sujet (ajouté sans être demandé) ? Un critère mal compris ?
2. **Règles et odeurs** : écarts aux règles écrites du dépôt (cite la règle), puis les odeurs de Fowler, toujours en « possible … » : nom mystérieux, code dupliqué, envie de fonctionnalité, paquets de données, obsession des primitifs, `switch` répétés, chirurgie au fusil (un changement éparpillé partout), changements divergents, généralité spéculative, chaînes d'appels, intermédiaire inutile, héritage refusé. Une règle du dépôt l'emporte toujours sur une odeur. Ignore ce que les outils vérifient déjà.
3. **Sécurité** (OWASP) : entrées non validées, injection (SQL, commandes, HTML), contrôle d'accès manquant, secrets dans le code ou les logs, données personnelles exposées (RGPD), dépendance ajoutée sans raison, configuration trop ouverte (CORS, en-têtes, ports).

## 3. Rendre le verdict
Pour le dépôt (commentaire de PR) : les constats par axe, chacun avec fichier, extrait et correction proposée, classés **bloquant** / **à corriger** / **suggestion**.
Pour le porteur, trois lignes au plus :
- « ✅ Prêt : fait ce qui était demandé, contrôles verts, rien de risqué. » ou
- « ⚠️ À corriger avant fusion : <le point en mots simples>. Je m'en occupe ? »
Les points bloquants se corrigent sur la même branche (via `construire`), puis on relit seulement ce qui a changé.

**Terminé quand** : aucun point bloquant, contrôles verts, verdict donné au porteur. La fusion reste sa décision.
