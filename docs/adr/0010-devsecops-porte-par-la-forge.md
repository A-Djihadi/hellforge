# DevSecOps porté par la Forge

Statut : accepté (DJIII, 11/12/2026). Interne : n'a pas à être détaillé au client.

La Forge applique les pratiques DevSecOps à chaque projet, sans effort du porteur :
- **Chaque PR** (workflow `securite.yml`, sur la Forge) : gitleaks (secrets), Trivy fs (dépendances, configuration, secrets ; HIGH/CRITICAL bloquants), Semgrep `p/default` (métriques désactivées), Trivy image si Dockerfile.
- **Chaque fusion** : SBOM CycloneDX conservé 90 jours en artefact.
- **Chaque semaine** : Dependabot (npm, docker, actions), alertes et correctifs automatiques GitHub, nouveau passage des scans ; audit de la Forge (Lynis, Trivy sur les images en service) avec alerte ntfy si faille critique.
- **Plateforme** : `main` protégée, prod sur approbation, aucun secret dans GitHub pour déployer (clé du runner), runner réservé aux dépôts privés, Docker avec rotation des journaux, `no-new-privileges`, `live-restore`.

## Conséquences
- Un scan peut bloquer une PR pour une faille non corrigée en amont : la règle est de mettre à jour ou de documenter l'exception, jamais de désactiver le contrôle.
- Les images de scan tournent sur la Forge : aucune donnée de code ne sort vers un service tiers.
