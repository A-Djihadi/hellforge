---
name: prototyper
description: Construire une maquette jetable pour trancher une question qu'on ne règle qu'en voyant - un écran, un parcours, une règle de calcul - et la montrer au porteur sur un lien de recette. À utiliser pendant le cadrage ou quand le porteur hésite entre plusieurs versions.
---

# Prototyper

Un prototype est du **code jetable qui répond à une question**. La question décide de sa forme. Règles de conversation : `../../references/porteur.md`.

## 1. Nommer la question
Écris-la en une phrase avec le porteur : « Quel formulaire en étapes convertit le plus clairement ? », « Le calcul de capacité d'emprunt donne-t-il les mêmes chiffres que l'Excel ? ».
- **Question d'apparence** → plusieurs variantes **radicalement différentes** sur une même page, que l'on change par un paramètre d'adresse (`?v=1`, `?v=2`…) et une petite barre flottante.
- **Question de logique** → une page HTML autonome avec des boutons qui font passer la règle par les cas difficiles, et l'état complet affiché après chaque action. Pour un calcul repris d'un Excel : un tableau « Excel / prototype / écart » sur des cas réels fournis par le porteur.

## 2. Construire vite
- Branche `proto/<sujet>`, fichiers nommés `prototype-…` à côté de l'endroit où vivra le vrai code.
- Aucun test, aucune finition, aucune persistance (sauf si c'est justement la question).
- PR **brouillon** avec l'étiquette `recette` : le porteur reçoit un lien. Explique-lui quoi regarder, en 3 points.

## 3. Récolter la réponse
- Note le verdict dans la fiche besoin (commentaire), avec ce qui a été appris et la variante retenue.
- La PR du prototype est **fermée sans fusion** ; la branche reste comme trace, citée dans la fiche.

**Terminé quand** : la question a une réponse écrite dans la fiche besoin et la recette du prototype est arrêtée (PR fermée). Propose ensuite `decouper`.
