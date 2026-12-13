---
name: aiguiller
description: Point d'entrée quand le porteur ne sait pas par où commencer - une idée, un problème, une envie d'amélioration, une question sur son produit. Choisit la bonne skill HellForge et l'explique en une phrase.
---

# Aiguiller

Avant de recommander une skill, lis son SKILL.md : les résumés ci-dessous servent à s'orienter. Règles de conversation : `../../references/porteur.md`.

## Le chemin principal : de l'idée à la mise en ligne
1. **`cadrer`** : une idée encore floue devient une fiche besoin claire (issue `besoin`).
2. **`prototyper`** *(si besoin)* : quand une question ne se tranche qu'en voyant (un écran, un parcours, un calcul), une maquette jetable sur un lien de recette.
3. **`decouper`** : la fiche besoin devient de petits tickets livrables un par un (`pret-pour-agent`).
4. **`construire`** : un ticket à la fois, tests d'abord, PR courte, lien de recette pour le porteur.
5. **`relire`** : contrôle avant fusion (besoin respecté, règles du projet, sécurité), verdict en clair.

Petite demande déjà claire (« change ce texte », « ajoute ce champ ») : va directement à `construire`.

## Les entrées à côté
- **Quelque chose ne marche pas** → `reparer`.
- **Ça marche mais c'est confus, laid ou peu lisible** → `ux-ui` (écrans) ou `anti-slop` (textes, contenu généré).
- **Le produit grandit, le code devient lourd, faut-il un nouveau service ?** → `architecture`.
- **Entretien du mois, mises à jour, dette** → `maintenir`.
- **Fin de séance, reprise plus tard, transmission au prestataire, ou « explique-moi »** → `passer-la-main`.
- **Serveurs, sauvegardes, alertes, nouveau projet sur la Forge** → skills d'infrastructure (`diagnostic`, `projet-ajouter`, `recette`…).

## Comment répondre
Une phrase pour reformuler ce que veut le porteur, la skill choisie et pourquoi, puis lance-la s'il dit oui. S'il hésite entre deux chemins, recommande le plus court.
