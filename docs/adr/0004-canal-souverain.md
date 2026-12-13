# Canal par défaut : Mattermost auto-hébergé

Statut : remplacé par l'ADR 0007 le 11/12/2026.

Décidé par DJIII le 04/12/2026. Le porteur parle aux agents et reçoit les alertes via Mattermost (Team Edition, gratuit) hébergé sur la Forge, avec l'appli mobile officielle. Hermes le prend en charge nativement. Le canal est un adaptateur : Slack reste possible pour un client qui l'impose, en acceptant un stockage aux US.

## Considered Options

- **Slack** : premier choix de DJIII pour l'usage, mais messages stockés aux US et historique limité à 90 jours en gratuit.
- **Matrix + Element** : le plus souverain (chiffrement de bout en bout), mais appli moins familière et intégration plus fragile (E2EE désactivé par défaut, sensible au décalage d'horloge).
- **Telegram, WhatsApp** : non auto-hébergeables.
