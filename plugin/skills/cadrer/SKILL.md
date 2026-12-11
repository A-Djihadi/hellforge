---
name: cadrer
description: Transformer une idée ou une demande floue du porteur en fiche besoin claire (issue GitHub « besoin ») par un entretien guidé, en tenant à jour le glossaire et les décisions du projet. À utiliser pour « j'ai une idée », « je voudrais que… », « on pourrait… », ou avant tout chantier de plus d'une journée.
---

# Cadrer

Règles de conversation : `../../references/porteur.md`. Lis d'abord `GLOSSARY.md`, `docs/adr/` et les issues ouvertes du dépôt.

## 1. L'entretien, par tours
Représente le sujet comme un **arbre de décisions** : chaque décision ouvre celles qui en dépendent. La **frontière**, ce sont les décisions dont les prérequis sont déjà tranchés.
- À chaque tour, pose les questions de la frontière, **trois au plus**, chacune avec ta recommandation. Une question qui dépend d'une autre encore ouverte attend le tour suivant.
- Commence par le **pourquoi** et le **pour qui** (quel problème, pour quel utilisateur, comment on saura que c'est réussi), puis le **quoi**, jamais le **comment** technique.
- **Scénarios concrets** : éprouve chaque règle par un cas limite (« un prospect remplit le formulaire deux fois : on garde les deux ? »).
- Les faits (ce que fait déjà le code, ce qui existe dans Notion ou ailleurs) : cherche-les toi-même, sans bloquer les autres questions.
- Si la réponse appartient à quelqu'un d'autre (comptable, notaire, partenaire), rédige pour le porteur un court questionnaire à lui transmettre, et mets la question en `a-decider`.

## 2. Le domaine, au fil de l'eau
- Un mot est tranché (« un *membre* est un prospect qui a payé ») : ajoute-le tout de suite à `GLOSSARY.md` (définition métier, aucun détail technique).
- Une décision est **difficile à défaire**, **surprenante sans contexte** et **le fruit d'un vrai arbitrage** : propose une ADR courte dans `docs/adr/`. Les trois conditions, sinon rien.

## 3. La fiche besoin
Quand la frontière est vide (tout est tranché, rien n'est supposé en silence), rédige l'issue `besoin` :
```
## Le problème        (vu par l'utilisateur)
## La solution         (vue par l'utilisateur)
## Parcours            liste numérotée exhaustive : « En tant que <qui>, je veux <quoi>, pour <bénéfice> »
## Règles et cas limites
## Comment on saura que c'est réussi
## Hors périmètre
## Décisions prises    (liens vers les ADR)
```
Pas de chemin de fichier ni de code. Relis-la avec le porteur.

**Terminé quand** : le porteur confirme « c'est bien ça » sur la fiche publiée. Propose ensuite `prototyper` si une question reste visuelle, sinon `decouper`.
