---
name: ux-ui
description: Concevoir ou revoir une interface - parcours, écrans, états, textes d'interface, accessibilité, mouvement - et la critiquer avec une grille avant de la livrer. À utiliser pour « fais un écran », « rends ça plus clair », « c'est moche », « est-ce que c'est accessible ? », ou avant toute recette d'une PR qui touche l'interface.
---

# UX / UI

Règles de conversation : `../../references/porteur.md`. Fiche de référence : `GRILLE.md` (critique, accessibilité, mouvement). Lis la charte du projet (`docs/charte.md` : couleurs, typographies, ton) ; si elle n'existe pas, propose de la créer au premier écran.

## 1. Partir de la personne, pas de l'écran
Avec le porteur, en une ou deux questions : **qui** utilise l'écran (prospect pressé sur téléphone, membre, admin), **ce qu'il vient faire** (une tâche principale, une seule) et **ce qui doit se passer ensuite** (mail, appel, simulation enregistrée). Note la réponse dans la fiche besoin.

## 2. Le parcours avant les pixels
Écris le parcours en étapes courtes (« arrive par une pub → voit le résultat du simulateur → laisse son numéro »), en comptant chaque champ et chaque clic : tout ce qui n'aide pas la tâche principale disparaît ou passe en second. Formulaire long = étapes, une question par écran sur mobile, progression visible.
Doute sur la forme : `prototyper` (2 ou 3 variantes jetables, le porteur choisit en voyant).

## 3. Construire l'écran
- **Mobile d'abord**, puis élargir. Une hiérarchie nette : un titre, une action principale visible sans défiler, le reste en dessous.
- **Jetons de design** : couleurs, espacements (échelle de 4 ou 8 px), tailles de texte et rayons définis une fois dans la charte et réutilisés ; aucune valeur en dur.
- **Tous les états** de chaque bloc : vide, chargement, erreur, succès, trop de contenu. Un écran sans état d'erreur n'est pas fini.
- **Textes d'interface** : un bouton dit ce qu'il fait (« Calculer mes frais », pas « Valider ») ; une erreur dit quoi faire (« Le code postal a 5 chiffres ») ; un écran vide propose la prochaine action. Le ton suit la charte, sans jargon. Pour tout texte long : `anti-slop`.
- **Accessibilité** (niveau WCAG 2.1 AA) et **mouvement** : critères dans `GRILLE.md`, vérifiés dans le code, pas à l'œil.

## 4. Critiquer avant de livrer
Passe la grille de `GRILLE.md` sur la recette (captures mobile 390 px et ordinateur 1280 px, par Playwright). Classe chaque constat **bloquant** / **à corriger** / **suggestion**, corrige les bloquants, puis envoie au porteur le lien de recette et les captures, avec 2 ou 3 choses précises à regarder.
Pour revoir un écran existant (« c'est moche », « ça ne convertit pas ») : même grille, puis au plus 3 propositions avec un avant/après et ta recommandation.

**Terminé quand** : grille passée sans bloquant, tous les états présents, contrôles verts, et le porteur a vu la recette sur son téléphone.
