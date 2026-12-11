---
name: passer-la-main
description: Transmettre un projet ou une session en cours - note de reprise pour une prochaine conversation, explication pas à pas pour le porteur, ou dossier d'accueil pour un nouveau prestataire. À utiliser pour « on reprend demain », « explique-moi comment ça marche », « un nouveau développeur arrive ».
---

# Passer la main

Règles de conversation : `../../references/porteur.md`. Adapté de `handoff` et `teach` (Matt Pocock, MIT). Demande d'abord **à qui** on passe la main : une prochaine conversation, le porteur lui-même, ou un nouvel intervenant.

## A. Vers une prochaine conversation
Écris `docs/reprise/<date>-<sujet>.md` sur une branche (ou un commentaire dans l'issue en cours) :
- Objectif et état actuel en 3 lignes.
- Ce qui est fait, avec liens (PR, issues, commits) ; **ne recopie pas** ce qui est déjà écrit ailleurs.
- Ce qui reste, dans l'ordre, et les décisions en attente du porteur.
- Pièges rencontrés et commandes utiles.
- Skills à utiliser ensuite (`construire`, `reparer`…).
Rien de secret ni de donnée personnelle. Au porteur : « Pour reprendre, ouvre une conversation et dis : reprends `docs/reprise/…` ».

## B. Vers le porteur (comprendre son projet)
Une notion à la fois, avec ses mots à lui :
1. Demande ce qu'il veut comprendre et ce qu'il sait déjà.
2. Explique en partant de ce qu'il voit (une page, un formulaire), puis le chemin derrière (« le formulaire envoie… la Forge vérifie… »), un schéma simple si utile.
3. Vérifie : une question à laquelle il répond avec ses mots. Corrige sans jugement.
4. Propose une mise en pratique sans risque (créer une issue, ouvrir une recette).
Les mots nouveaux qu'il adopte vont dans le `GLOSSARY.md`.

## C. Vers un nouvel intervenant (prestataire, développeur)
Complète `docs/accueil.md` du projet : à quoi sert le projet, modules et interfaces (`architecture`), comment lancer les tests en local, cycle issue → PR → recette → fusion, accès à demander au porteur (jamais transmis par écrit), ADR à lire, points fragiles connus. Teste toi-même les étapes de lancement avant de les écrire.

**Terminé quand** : le document de reprise ou d'accueil est dans le dépôt (via PR), ou le porteur a reformulé la notion avec ses mots.
