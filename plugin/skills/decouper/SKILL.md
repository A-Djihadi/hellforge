---
name: decouper
description: Découper une fiche besoin (ou un gros chantier) en petits tickets GitHub livrables un par un, chacun visible en recette, avec ses dépendances et des critères d'acceptation écrits pour le porteur. À utiliser après cadrer, ou pour trier les demandes et bugs arrivés en vrac.
---

# Découper

Règles de conversation : `../../references/porteur.md`. Lis la fiche besoin (corps et commentaires), le glossaire, les ADR et le code concerné.

## 1. Préparer le terrain
Cherche ce qui rendrait le changement facile (« rendre le changement facile, puis faire le changement facile ») : ce **pré-travail** devient le premier ticket.

## 2. Des tranches verticales
Chaque ticket est une **balle traçante** : un chemin étroit mais **complet** à travers toutes les couches (données, logique, écran, tests), **démontrable seul en recette**, et assez petit pour une séance de travail.
- Jamais une tranche horizontale (« toute la base de données », puis « tous les écrans »).
- Chaque ticket déclare ses **bloquants** : les tickets qui doivent être finis avant lui.
- Exception, le **grand renommage** qui casse tout d'un coup : en trois temps, *ajouter* la nouvelle forme à côté de l'ancienne, *migrer* par lots, *retirer* l'ancienne.

## 3. Valider avec le porteur
Présente la liste dans l'ordre de livraison, en clair :
`1. <titre> — ce qu'on pourra voir : … — après : (rien | 1, 2)`.
Demande : la taille des étapes lui convient-elle ? l'ordre suit-il ses priorités ? Itère jusqu'à son accord.

## 4. Publier
Une issue par ticket, bloquants d'abord, en sous-issues de la fiche besoin, étiquette `pret-pour-agent` :
```
## Ce qu'on pourra voir      (comportement de bout en bout, vu par l'utilisateur)
## Critères d'acceptation     - [ ] Quand <situation>, alors <résultat observable>
## Bloqué par                 #…  ou « rien, peut démarrer »
```
Pas de chemin de fichier ni de code. Ne modifie pas la fiche besoin elle-même, ajoute seulement un commentaire listant les tickets.

## Trier des demandes arrivées en vrac
Pour chaque issue sans étiquette : relis-la, vérifie le constat (reproduis un bug, regarde si c'est déjà fait), puis propose au porteur une catégorie (`bug` ou `besoin`) et un état : `pret-pour-agent` (avec un brief clair), `a-decider` (question au porteur), ou fermeture motivée. Il tranche ; tu appliques.

**Terminé quand** : chaque ticket publié a des critères observables, ses bloquants, et le porteur a validé l'ordre. Propose `construire` sur le premier ticket sans bloquant.
