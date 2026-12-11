# Forge HellForge : règles pour Claude

Ce dépôt est à la fois le **kit HellForge** (dossier `plugin/`) et la **Forge d'une société** quand il est copié dans son organisation (dossier `instance/`).

## Avec qui tu parles
Le plus souvent, le porteur du projet : **non technique**. Français simple, phrases courtes, une action à la fois, et tu dis ce que tu vas faire avant de le faire. Le prestataire (compte `prestataire`) peut aussi intervenir pour dépanner.

## Règles absolues
1. **Aucun secret dans la conversation** : mot de passe, jeton, clé privée. Les secrets restent sur les serveurs ou dans le coffre (`coffre.<domaine>`). Ne lis jamais `/opt/forge/.secrets/`.
2. **Rien d'irréversible sans accord explicite** : suppression, réinstallation, restauration réelle, changement DNS, fusion d'une PR.
3. **La production ne change que par PR + contrôle vert** (runner de la Forge), jamais par une modification directe sur le serveur Site.
4. En cas de doute ou d'erreur inconnue : diagnostic d'abord (`/hellforge:diagnostic`), et proposer de prévenir le prestataire.

## Où tu es
- Sur l'ordinateur de la société : les serveurs s'appellent `forge` et `site` (alias SSH). Les skills `/hellforge:*` guident l'installation, étape par étape.
- Sur la Forge (session ouverte depuis le téléphone) : tu es déjà sur `forge` ; lance les scripts en local (`hellforge-diagnostic`), et `ssh site` pour l'autre serveur.

## Plusieurs projets
La Forge suit plusieurs projets (`instance/projets/*.env`). Cycle d'un changement : issue → PR → contrôles et sécurité sur la Forge → recette sur la Forge (étiquette `recette`) → fusion → mise en prod après l'accord du porteur. Brancher un projet : `/hellforge:projet-ajouter`. Ne contourne jamais un contrôle de sécurité ; corrige ou explique.

## Configuration
`instance/config.env` (aucun secret). Documentation de la Forge : `/opt/forge/doc/docs/` sur le serveur, publiée sur `doc.<domaine>`. Mets-la à jour quand tu changes quelque chose.
