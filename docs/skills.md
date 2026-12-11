# Catalogue des skills HellForge

Documentation technique, destinée au prestataire et à un développeur qui reprend une Forge. Le guide client ne présente que les usages utiles au porteur (voir la dernière section) ; les noms des skills n'y apparaissent pas tous.

Toutes les skills sont dans `plugin/skills/` et s'appellent `/hellforge:<nom>`. Elles partagent les règles de conversation de `plugin/references/porteur.md` : une décision à la fois avec une recommandation, les faits cherchés par Claude, le cycle issue → PR → contrôles → recette → accord du porteur → fusion, aucun secret.

## Skills de produit (12)

| Skill | Rôle | Sortie | Source principale |
|---|---|---|---|
| `aiguiller` | Point d'entrée, choisit la skill adaptée | Une recommandation | ask-matt |
| `cadrer` | Idée floue → fiche besoin, glossaire, ADR | Issue `besoin`, `GLOSSARY.md`, `docs/adr/` | grilling, domain-modeling, to-spec |
| `prototyper` | Trancher une question en voyant | Maquette jetable en recette | prototype |
| `decouper` | Fiche besoin → tickets verticaux ordonnés ; tri des demandes brutes | Issues `pret-pour-agent` avec bloquants | to-tickets, triage, wayfinder |
| `construire` | TDD rouge → vert, PR, recette | PR + lien de recette | tdd, implement |
| `architecture` | Monolithe modulaire par défaut, 3 questions avant un service, rapport d'amélioration | Modules et interfaces, tickets, ADR | codebase-design, improve-codebase-architecture |
| `relire` | Revue en 3 axes (besoin, règles et odeurs, sécurité OWASP) | Commentaire de PR + verdict en clair | code-review |
| `reparer` | Diagnostic de bug ou lenteur par boucle de vérification | PR avec test de non-régression | diagnosing-bugs |
| `maintenir` | Entretien mensuel : dépendances, alertes, dette, journal | PR d'entretien, tickets, `CHANGELOG.md` | retro |
| `passer-la-main` | Reprise de session, explication au porteur, accueil d'un intervenant | `docs/reprise/`, `docs/accueil.md` | handoff, teach |
| `ux-ui` | Parcours, écrans, états, textes d'interface, accessibilité AA, mouvement | Écran en recette + grille passée | Principes du profil designer, WCAG 2.1 |
| `anti-slop` | Texte client précis et non générique | Texte final + changements expliqués | Chaînes d'écriture Hermes |

Fichiers d'appui : `construire/TESTS.md`, `architecture/PROFONDEUR.md`, `ux-ui/GRILLE.md`, `anti-slop/TICS.md`.

### Le chemin type
`cadrer` → (`prototyper`) → `decouper` → `construire` ×N → `relire` → recette → fusion par le porteur. `reparer`, `ux-ui`, `anti-slop`, `architecture`, `maintenir` et `passer-la-main` se branchent à côté ; `aiguiller` oriente quand le porteur ne sait pas.

### Conventions
- **Suivi** : GitHub Issues du dépôt du projet. Étiquettes `besoin`, `pret-pour-agent`, `bug`, `maintenance`, `recette`, `a-decider`.
- **Architecture** : monolithe modulaire par défaut ; un service séparé seulement si rythme, technologie ou isolement l'exige (`architecture`).
- **Tests** : à l'interface publique des modules ; on ne simule que les dépendances externes.
- **Sécurité** : `securite.yml` (gitleaks, Trivy, Semgrep, SBOM) et Dependabot sont dans le modèle de projet ; `relire` ajoute la lecture OWASP ; aucun contrôle n'est désactivé.

## Skills d'infrastructure (10)

`demarrer`, `serveurs-durcir`, `forge-installer`, `sauvegardes`, `runner-github`, `pilotage-telephone`, `reprise-test`, `diagnostic`, `projet-ajouter`, `recette`. Elles installent et exploitent la Forge et le serveur Site ; voir `docs/adr/0007` à `0010` et le guide d'installation.

## Ajouter ou modifier une skill
1. Branche dans `A-Djihadi/hellforge`, dossier `plugin/skills/<nom>/SKILL.md` (front matter `name` + `description` qui dit **quand** l'utiliser).
2. Garder le SKILL.md court ; le détail va dans un fichier d'appui lié.
3. Pointer vers `../../references/porteur.md` et finir par un critère « Terminé quand ».
4. `claude plugin validate .` puis PR ; essai en conditions réelles sur un projet de test avant fusion.
5. Une Forge cliente récupère la nouvelle version par `/plugin marketplace update` (copie du client) puis mise à jour de son dépôt.

## Ce que voit le porteur
Le guide client ne parle pas de « skills ». Il présente cinq façons de demander, en langage courant :
- « J'ai une idée de … » (Claude cadre, découpe et construit).
- « Ça ne marche pas : … » (diagnostic et réparation).
- « Rends cet écran plus clair » / « Réécris ce texte » (UX et écriture).
- « Fais l'entretien du mois » (mises à jour et sécurité).
- « Explique-moi comment marche … » (transmission).
Plus les commandes d'exploitation utiles au porteur : `/hellforge:diagnostic` et `/hellforge:projet-ajouter`.

## Provenance et licences
Voir `plugin/references/NOTICE.md`. Les skills de Matt Pocock sont sous licence MIT (`plugin/references/LICENSE-mattpocock-skills`) ; leur adaptation garde cette mention. Le reste du kit est propriétaire.
