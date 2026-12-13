# Glossaire HellForge

- **HellForge** : le produit (modèle commun, catalogue, scripts d'installation).
- **Forge** (ou instance) : une installation de HellForge chez un client, sur son VPS, avec son nom propre (ex. Forge Vulcain).
- **Porteur** : la personne non-dev côté client. Elle fait trois gestes : demander, valider, consulter.
- **Mainteneur** : le prestataire technique (DJIII) qui valide les PR et maintient la Forge.
- **Repreneur** : un développeur qui arrive sur le projet et doit pouvoir reprendre seul grâce à la Forge.
- **Agent** : un profil Hermes avec un rôle, un modèle et des skills (Documentaliste, Sentinelle, Concierge en v1).
- **Skill** : une compétence au format SKILL.md, utilisable par Hermes et Claude Code.
- **Catalogue** : le registre Git des agents et skills installables sur une Forge.
- **Portail** : la page d'accueil web (PWA) de la Forge : statut, doc, coffre, canal des agents.
- **Canal** : comment le porteur parle à la Forge : l'appli Claude (Remote Control) en v0 ; alertes par ntfy.
- **Runner** : la machine de build GitHub Actions installée sur la Forge.
- **Shadow** : période où un nouvel agent tourne sans effet réel, ses sorties sont seulement relues.
- **Reprise** : reconstruire le service du client à partir de la Forge seule.
