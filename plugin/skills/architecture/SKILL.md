---
name: architecture
description: Choisir ou améliorer la forme d'un projet - monolithe modulaire par défaut, découpage en modules profonds, décision argumentée avant de créer un service séparé, contrats d'API et ADR. À utiliser quand on démarre un projet, quand on se demande « faut-il un service à part ? », ou quand le code devient pénible à faire évoluer.
---

# Architecture

Règles de conversation : `../../references/porteur.md`. Vocabulaire obligatoire (module, interface, profondeur, couture, adaptateur, levier, localité) : `PROFONDEUR.md`. Lis le glossaire et les ADR du dépôt : une décision déjà écrite ne se rediscute pas sans fait nouveau.

## Le choix par défaut : monolithe modulaire
Une seule application, un seul déploiement, une seule base, **découpée en modules** qui portent les mots du glossaire (`prospects`, `simulateurs`, `contenus`…). Chaque module expose une petite interface ; les autres modules ne touchent jamais ses tables ni ses fichiers internes. C'est le meilleur rapport simplicité / évolutivité pour une petite équipe, et le jour où un module doit vraiment partir, sa couture existe déjà.

## Faut-il un service séparé ? (les 3 questions)
Ne propose un service à part que si **au moins une** réponse est oui, avec un fait à l'appui :
1. **Rythme différent** : ce morceau doit être livré, redémarré ou monté en charge indépendamment du reste (ex. un traitement lourd de nuit).
2. **Technologie imposée** : il exige un langage ou un moteur que le reste n'utilise pas (ex. un outil Python de calcul).
3. **Isolement exigé** : sécurité, données sensibles ou panne qui ne doit pas emporter le site.
Sinon : un module de plus dans le monolithe. Au porteur : « Je recommande de garder ça dans l'application (plus simple, moins cher à héberger). On pourra le sortir plus tard sans tout refaire. »
Si un service est retenu : contrat d'API écrit (`docs/api/<service>.md` : routes, entrées, sorties, erreurs, version), un adaptateur réel et un adaptateur de test, une entrée `compose` et un ADR.

## Démarrer un projet
1. À partir de la fiche besoin et du glossaire, propose 3 à 6 modules, chacun en une phrase « ce qu'il sait faire ».
2. Pour chacun : son interface (ce que les autres ont le droit d'appeler) et ses dépendances classées (`PROFONDEUR.md`).
3. Arborescence, outillage de tests, lint et `compose.yml` alignés sur le modèle `templates/projet/` de la Forge (contrôles et sécurité déjà branchés).
4. ADR seulement si la décision est difficile à défaire, surprenante sans contexte, et le fruit d'un vrai arbitrage.

## Améliorer un projet existant
1. **Où regarder** : si le porteur a nommé une gêne, pars de là ; sinon `git log --oneline` sur les derniers mois, et les fichiers qui reviennent le plus.
2. **Repérer les frictions** : comprendre un concept oblige à sauter entre beaucoup de petits fichiers ; un module dont l'interface est aussi compliquée que l'intérieur ; des modules qui fouillent dans les données des autres ; ce qui n'est pas testable par son interface.
3. **Test de suppression** sur chaque suspect : si on l'enlève, la complexité disparaît (simple passe-plat, à fusionner) ou réapparaît chez plusieurs appelants (il mérite sa place).
4. **Rapport** au porteur : au plus 3 pistes, chacune avec le gain en clair (« les prochains changements de simulateur toucheront un seul endroit »), l'effort (S/M/L) et ta recommandation. Chaque piste retenue devient un ticket via `decouper`.

**Terminé quand** : les modules et leurs interfaces sont écrits dans la doc du projet (ou les pistes sont devenues des tickets), et tout ADR nécessaire est rédigé.
