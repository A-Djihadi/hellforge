---
name: construire
description: Réaliser un ticket ou une petite demande claire en développement piloté par les tests - comportements validés d'abord, un test rouge puis le code minimal, PR courte, lien de recette pour le porteur. À utiliser pour « fais-le », « construis le ticket #… », ou toute modification du code d'un projet.
---

# Construire

Règles de conversation : `../../references/porteur.md`. Lis le ticket (et sa fiche besoin), le glossaire, les ADR et le `CLAUDE.md` du dépôt. Si le ticket a des bloquants ouverts, arrête-toi et dis-le.

## 1. Se mettre d'accord sur ce qu'on vérifie
Traduis les critères d'acceptation en **comportements observables**, puis choisis les **coutures** : les points d'entrée publics où un test observe le comportement sans regarder à l'intérieur (une route HTTP, une fonction de calcul, un écran). Le moins de coutures possible, le plus haut possible.
Au porteur, montre seulement la liste : « Je vais vérifier que : 1) … 2) … ». Il valide ou complète.
Pour la forme d'un module (profondeur, couture, adaptateur) : vocabulaire dans `../architecture/PROFONDEUR.md`.

## 2. La boucle rouge → vert
Branche `ticket-<n>-<sujet>`. Puis, **une tranche à la fois** :
1. **Rouge** : un test qui décrit un comportement et échoue pour la bonne raison (lance-le, montre l'échec).
2. **Vert** : le code minimal pour le faire passer. Rien d'anticipé, aucune option « pour plus tard ».
3. Recommence avec le comportement suivant, en t'appuyant sur ce que la tranche précédente a appris.
Écrire tous les tests d'abord puis tout le code est l'anti-modèle : on teste alors une forme imaginée.
Qu'est-ce qu'un bon test, quand simuler une dépendance : `TESTS.md`.
Un calcul repris d'un Excel : les valeurs attendues viennent de l'Excel du porteur, jamais recalculées comme le code.

## 3. Finir proprement
- Lance tous les contrôles du dépôt (tests, lint, types) : tout vert.
- Nettoyage : ce qui a été ajouté et n'est plus utile disparaît ; le code se lit sans commentaire superflu.
- PR courte avec le modèle du dépôt : « Ce que ça change » en une phrase pour le porteur, comment le vérifier, `Closes #<ticket>`.
- Ajoute l'étiquette `recette`, attends le lien, et envoie-le au porteur avec 2 ou 3 choses précises à essayer.
- Fais passer `relire` avant de proposer la fusion.

**Terminé quand** : contrôles verts sur la PR, `relire` sans point bloquant, et le porteur a essayé la recette. La fusion (donc la mise en ligne, après son approbation) reste sa décision.
