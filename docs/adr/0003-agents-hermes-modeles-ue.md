# Agents sous Hermes, modèles hébergés en UE

Les agents de la Forge tournent sous Hermes Agent (Docker, sur la Forge), avec la clé API du client et un plafond mensuel en euros. Par défaut, les modèles sont ceux de Mistral via l'endpoint UE (api.eu.mistral.ai, tarif ×1,1) : petit modèle pour Concierge et Sentinelle, Mistral Large pour le Documentaliste. Claude n'est activé qu'en option, via le routage UE d'OpenRouter (plan Business), si le client accepte des données traitées en UE par un hébergeur américain.

## Considered Options

- **OpenBot (openbot.run)** : licence PolyForm Noncommercial (licence payante par membre chez un client), compte OpenBot obligatoire même auto-hébergé, ni Docker ni messagerie : contraire à la souveraineté.
- **API Anthropic directe** : pas d'option de traitement en UE (seulement « us » ou « global », vérifié le 04/12/2026).
- **Abonnement Claude partagé** : interdit par les conditions d'Anthropic pour un usage client.
