# PRD HellForge v1

Fait partie de : tâche Notion « HellForge, cadrer le toolkit » (https://app.notion.com/p/42bacdfa4df081f2b3f9d9e005e0aec0). Cadrage par questions (grill-me) avec DJIII, 03-04/12/2026, Q1 à Q38. Vocabulaire : [GLOSSARY.md](../GLOSSARY.md).

> **Révision du 11/12/2026 (v0 Level Up)** : pilotage par Claude Remote Control au lieu de Mattermost (ADR 0007), Forge = machine de build via runner GitHub au lieu de Hermes (ADR 0008), alertes ntfy, portail et Grafana conservés. Les agents Hermes et le SSO sont reportés après la v0. Les mentions de Mattermost et Hermes ci-dessous valent pour la cible, pas pour la v0.

## Problem Statement

Un porteur de projet non-dev (ex. Level Up France) fait développer son produit par un prestataire et des agents IA. Il ne maîtrise ni son code, ni sa doc, ni ses accès : si le prestataire disparaît, personne ne peut reprendre. Les outils existants sont soit pour développeurs, soit des SaaS américains qui sortent ses données d'Europe. Il n'a pas d'interface simple, depuis son téléphone, pour savoir où en est son produit, demander une évolution ou valider une mise en production.

## Solution

HellForge installe sur un VPS au nom du client une **Forge** : coffre-fort et source de vérité (code, doc technique et fonctionnelle, secrets), surveillance et sauvegardes, et une équipe d'agents IA. Le porteur ne fait que trois gestes depuis son téléphone : **demander** (à un agent, dans Mattermost), **valider** (une PR, une mise en prod, d'un bouton), **consulter** (le portail : statut, doc, accès). Tout reste en Europe, la Forge permet à un repreneur de se greffer, et elle sert de base aux futures applis du client (mobile, SaaS).

## User Stories

### Porteur (non-dev)
1. En tant que porteur, je veux ouvrir le portail depuis l'icône de mon téléphone, afin d'accéder à tout sans retenir d'adresses.
2. En tant que porteur, je veux me connecter une seule fois (passkey ou 2FA), afin de ne pas gérer un mot de passe par service.
3. En tant que porteur, je veux voir en un coup d'œil si mon site va bien, afin d'être rassuré sans lire de graphique.
4. En tant que porteur, je veux poser une question en français au Concierge (« où en est le formulaire ? »), afin d'avoir une réponse tirée de la doc et des tâches.
5. En tant que porteur, je veux demander une évolution en une phrase, afin qu'elle devienne une tâche dans mon outil de suivi.
6. En tant que porteur, je veux recevoir une alerte en langage clair quand le site a un problème, afin de savoir quoi faire (souvent : rien, c'est pris en charge).
7. En tant que porteur, je veux approuver une mise en production d'un bouton, afin de garder la décision sans toucher au code.
8. En tant que porteur, je veux lire la doc fonctionnelle de mon produit sur mon téléphone, afin de répondre à un partenaire ou un client.
9. En tant que porteur, je veux retrouver mes accès (comptes, abonnements) dans le coffre, afin de ne jamais dépendre du prestataire.
10. En tant que porteur, je veux voir ce que les agents m'ont coûté ce mois-ci et le plafond, afin de maîtriser mon budget IA.
11. En tant que porteur, je veux demander l'ajout d'un nouvel agent du catalogue, afin d'étendre la Forge sans développement.
12. En tant que porteur, je veux pouvoir exporter toutes mes données, afin de rester propriétaire et libre de changer de prestataire.

### Mainteneur (prestataire)
13. En tant que mainteneur, je veux installer une Forge neuve sur un VPS vierge avec un script guidé, afin de livrer un client en moins d'une journée.
14. En tant que mainteneur, je veux que chaque Forge suive une version du modèle commun, afin de propager les correctifs à tous les clients.
15. En tant que mainteneur, je veux ajouter un agent ou une skill depuis le catalogue par une commande qui ouvre une PR, afin que tout ajout soit relu et traçable.
16. En tant que mainteneur, je veux qu'un nouvel agent tourne d'abord en shadow, afin de vérifier ses sorties avant qu'il agisse.
17. En tant que mainteneur, je veux plafonner le coût IA par agent et par mois en euros, afin d'éviter toute dérive.
18. En tant que mainteneur, je veux que les secrets soient injectés au déploiement depuis Vaultwarden, afin qu'aucun agent ni prompt ne les voie.
19. En tant que mainteneur, je veux recevoir un mail pour toute alerte critique, afin de réagir même hors Mattermost.
20. En tant que mainteneur, je veux un test de reprise guidé chaque trimestre, afin de prouver que la reprise fonctionne.
21. En tant que mainteneur, je veux un tableau Grafana par Forge, afin de diagnostiquer sans me connecter en SSH.
22. En tant que mainteneur, je veux que les PR du client ne puissent fusionner qu'avec une CI verte, afin que la prod ne change que par PR + pipeline.

### Repreneur (nouveau développeur)
23. En tant que repreneur, je veux recevoir une invitation SSO, afin d'accéder à tout ce qu'il faut et rien de plus.
24. En tant que repreneur, je veux un guide d'arrivée tenu à jour par le Documentaliste, afin d'être opérationnel en un jour.
25. En tant que repreneur, je veux un runbook de reprise testé, afin de reconstruire le service à partir de la Forge seule.
26. En tant que repreneur, je veux les ADR du projet client, afin de comprendre pourquoi les choses sont faites ainsi.

### Agents
27. En tant que Documentaliste, je veux être déclenché à chaque PR fusionnée, afin de mettre à jour la doc concernée par une PR de doc.
28. En tant que Sentinelle, je veux recevoir les alertes Grafana, afin de les traduire en message clair et de vérifier les sauvegardes chaque jour.
29. En tant que Concierge, je veux lire la doc Git et l'outil de tâches du client, afin de répondre sans inventer, et de transmettre ce que je ne sais pas.

## Implementation Decisions

- **Une Forge par client** sur VPS OVH ≥ 8 Go / 4 cœurs au nom du client (ADR 0001).
- **Déploiement** : Docker Compose + script d'installation guidé et idempotent (skill wizard), testé sur VPS vierge. Dokploy en option.
- **Services de la Forge** : Caddy (HTTPS), SSO (Authelia ou Pocket ID, ADR à écrire après prototype), Forgejo ou miroir Git (à trancher), Vaultwarden, MkDocs Material, Prometheus + Loki + Grafana + Alertmanager, Mattermost Team Edition, Hermes Agent, restic.
- **Doc** : Markdown dans Git, seule mémoire des agents en v1 (ADR 0002).
- **Agents** : Hermes, modèles Mistral UE par défaut, Claude via OpenRouter UE en option, clé et plafond en € au nom du client (ADR 0003).
- **Canal** : Mattermost auto-hébergé ; Slack en adaptateur optionnel (ADR 0004).
- **Catalogue** : registre Git des agents (profil Hermes + modèle + skills + plafond) et des skills au format SKILL.md. Interface unique « ajouter X » : par phrase au Concierge ou par commande ; produit une PR sur la Forge, l'agent démarre en shadow. Un plugin Claude Code privé `hellforge` expose ces commandes et les conventions (CLAUDE.md, modèles de PR, runbooks).
- **Tâches** : dans l'outil du client (Notion chez Level Up), via connecteur ; la Forge n'a pas de gestionnaire de tâches.
- **Portail** : PWA simple, conçue avec les skills design (prototype jetable validé avant build), indépendante de Soitsu Studio.
- **Droits** : le porteur approuve, ne fusionne jamais sans CI verte.
- **Sauvegardes** : restic chiffré vers OVH Object Storage, vérification quotidienne, reprise trimestrielle (ADR 0005).
- **Langue** : français en v1.
- **Licence** : propriétaire, données au client (ADR 0006).

## Testing Decisions

- Un bon test vérifie un comportement visible de l'extérieur, jamais un détail d'implémentation.
- **Test principal (la plus haute couture)** : installer une Forge sur un VPS vierge avec le script, puis vérifier de l'extérieur : portail accessible via SSO, doc publiée, alerte simulée reçue dans Mattermost, question au Concierge avec réponse sourcée.
- **Test de reprise** : détruire le VPS de test, reconstruire le service depuis la sauvegarde restic seule, chronométrer.
- **Catalogue** : ajouter un agent du catalogue ouvre une PR valide et l'agent démarre en shadow.
- **Plafond** : un agent qui dépasse son plafond s'arrête et prévient.
- Pas d'antériorité de tests dans ce dépôt ; s'inspirer des runs shadow de Soitsu.

## Out of Scope

- SaaS mutualisé multi-clients.
- Développement des applis futures du client (mobile, SaaS) : la Forge en est le socle, pas l'auteur.
- Mémoire Hindsight ou Notion pour les agents (réévaluée après un mois d'usage).
- Interface en anglais.
- Appli mobile native (la PWA et l'appli Mattermost suffisent).
- Calendrier : travail en avance de phase, pas de date fixée. La Forge Vulcain de Level Up (lot 3 du devis) sert de v0.

## Further Notes

- Offre commerciale : forfait d'installation (≈ 2,5 à 3 j) + maintenance mensuelle, sur le modèle du devis Level Up ; chiffrage après la v0.
- Points encore ouverts (ADR à venir) : choix du SSO, Forgejo auto-hébergé ou simple miroir, adaptateur Notion pour le Concierge, catalogue v1 au-delà des trois agents.
- Tension signalée : Obsidian, cité au départ, reste un simple éditeur local (ADR 0002).
