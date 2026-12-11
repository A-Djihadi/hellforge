# Vocabulaire de conception : modules profonds

Adapté de la skill `codebase-design` de Matt Pocock (MIT, voir `../../references/NOTICE.md`). Emploie ces mots exactement, dans le code, les tickets et les PR ; évite « composant », « service » ou « frontière » quand tu parles d'un module.

## Les mots
- **Module** : tout ce qui a une interface et un intérieur (une fonction, un fichier, un dossier de l'application).
- **Interface** : tout ce qu'un appelant doit savoir pour bien s'en servir : signature, mais aussi règles d'ordre, erreurs possibles, configuration requise, lenteurs.
- **Profondeur** : beaucoup de comportement derrière une petite interface. Un module **profond** donne du **levier** à ses appelants et de la **localité** à ceux qui le maintiennent (un bug se corrige à un seul endroit). Un module **superficiel** a une interface presque aussi compliquée que son intérieur : à éviter.
- **Couture** : l'endroit où l'on peut changer un comportement sans modifier le code à cet endroit ; c'est là que vit l'interface.
- **Adaptateur** : ce qui remplit une couture (le vrai fournisseur de mail, ou un faux pour les tests).

## Les principes
- **L'interface est la surface de test.** Les tests passent par la même couture que les appelants. Vouloir tester « derrière » l'interface signale un module mal formé.
- **Test de suppression** : imagine le module supprimé. La complexité disparaît : c'était un passe-plat. Elle réapparaît chez N appelants : il mérite sa place.
- **Un adaptateur = couture hypothétique, deux = couture réelle.** N'ajoute une couture que si quelque chose varie vraiment de part et d'autre (en général : production et test).
- **Reçois tes dépendances, ne les crées pas** ; **rends un résultat plutôt qu'un effet de bord** ; **petite surface** (peu de fonctions, peu de paramètres).

## Classer les dépendances (et comment tester)
1. **En mémoire** (calcul pur) : pas d'adaptateur, on teste directement par l'interface. Exemple : un simulateur de frais de notaire.
2. **Remplaçable en local** (base de données, fichiers) : on teste avec la vraie chose en version locale (base de test jetable), sans couture exposée.
3. **À nous mais distant** (un autre service du projet) : une couture (port) avec un adaptateur HTTP en production et un adaptateur en mémoire en test.
4. **Externe** (CRM, envoi de mails, paiement) : une couture avec un faux adaptateur en test. On ne simule jamais nos propres modules.

## Remplacer, ne pas empiler
Quand des modules superficiels sont fusionnés en un module profond, les anciens tests de détail deviennent inutiles : on les supprime et on écrit les tests à l'interface du nouveau module. Un bon test survit à un remaniement interne.
