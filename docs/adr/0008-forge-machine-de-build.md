# La Forge est la machine de build, à la place de Hermes

Statut : accepté (DJIII, 11/12/2026).

Les builds, contrôles de PR, déploiements et l'exécution de Claude Code dans GitHub (`anthropics/claude-code-action`, déclenché par `@claude`) tournent sur la Forge via un **runner GitHub Actions auto-hébergé** (étiquette `forge`), authentifié par l'abonnement Claude du client (`CLAUDE_CODE_OAUTH_TOKEN`). C'est l'équivalent, chez le client, des sessions Claude Code dans le cloud.

Hermes n'est pas installé en v0 : les agents autonomes (Documentaliste, Sentinelle, Concierge) sont reportés. La surveillance est un script simple (`hellforge-surveiller`) et la doc est mise à jour par Claude pendant les sessions.

## Conséquences
- Pas de minutes GitHub consommées, pas de secret de déploiement dans GitHub : le runner porte sa propre clé vers le serveur Site.
- Le runner peut lancer des conteneurs (groupe docker) : il est réservé aux dépôts **privés** de l'organisation.
- L'usage de Claude en CI partage les limites de l'abonnement Pro avec le pilotage par téléphone.
