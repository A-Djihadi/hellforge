# HellForge

Forge souveraine prête à l'emploi pour un porteur de projet non-dev : coffre-fort, source de vérité (doc, code), surveillance, sauvegardes, machine de build, et pilotage depuis le téléphone avec Claude.

Chaque client reçoit **son instance**, sur ses VPS, nommée avec lui (ex. « Forge Vulcain » chez Level Up France). Le client copie ce dépôt dans son organisation GitHub : sa Forge lui appartient.

## Installer
Dans Claude Code, depuis la copie du dépôt :
```
/plugin marketplace add ~/forge-vulcain
/plugin install hellforge@hellforge
```
puis suivre les étapes : `/hellforge:demarrer`, `serveurs-durcir`, `forge-installer`, `sauvegardes`, `runner-github`, `pilotage-telephone`, `reprise-test`. Ensuite, pour chaque application : `/hellforge:projet-ajouter`, et `/hellforge:recette` pour essayer avant la prod. À tout moment : `/hellforge:diagnostic`.

## Contenu
- `plugin/` : skills, scripts serveur, modèles (Forge, Site, dépôt de projet avec workflows, Dependabot, CLAUDE.md).
- `docs/skills.md` : catalogue technique des skills (produit et infrastructure), conventions, ajout d'une skill.
- `instance/projets/` : un fichier par projet suivi par la Forge.
- `instance/config.env` : configuration du client, sans secret.
- `docs/` : [PRD](docs/prd.md), [ADR](docs/adr/), [glossaire](GLOSSARY.md).

Statut : v0 (décembre 2026), première instance chez Level Up France. Scripts vérifiés (shellcheck, compose, plugin) mais pas encore exécutés sur un VPS réel.
Licence : propriétaire, tous droits réservés (ADR 0006).
