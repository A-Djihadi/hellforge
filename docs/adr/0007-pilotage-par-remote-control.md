# Pilotage par Claude Remote Control, Mattermost abandonné

Statut : accepté (DJIII, 11/12/2026). Remplace l'ADR 0004.

Le porteur pilote sa Forge depuis l'appli Claude de son téléphone : Claude Code tourne sur la Forge en mode serveur Remote Control, avec l'abonnement **Claude Pro au nom du client** (une clé API est jugée trop sensible pour un non-initié, et Remote Control ne l'accepte pas). Le téléphone devient l'interface client ↔ VPS : Mattermost perd sa raison d'être et n'est pas installé.

Les alertes passent par **ntfy** auto-hébergé sur la Forge (notification poussée sur le téléphone, sans compte). Le **portail web** et **Grafana** restent, pour la forme et pour un initié.

## Conséquences
- Les échanges avec Claude transitent par Anthropic (hors UE) : acceptable pour le pilotage et le code, à éviter pour les données personnelles des prospects (voir ADR 0003, qui reste la cible pour des agents autonomes).
- Les actions sensibles restent soumises à l'accord du porteur (mode de permission par défaut, demandes poussées sur le téléphone).
- Le prestataire n'utilise pas la session du client : il dépanne avec son propre compte SSH `prestataire`.
