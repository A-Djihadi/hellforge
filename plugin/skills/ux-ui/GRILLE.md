# Grille UX / UI

À passer sur chaque écran avant recette. Un « non » sur une ligne marquée ★ est bloquant.

## Clarté (5 secondes)
- ★ En 5 secondes, on comprend où l'on est, ce qu'on peut faire ici et quelle est l'action principale.
- Une seule action principale par écran, visuellement dominante ; les actions secondaires sont plus discrètes.
- L'ordre de lecture suit l'ordre de la tâche ; les éléments liés sont groupés, les autres séparés par l'espace plutôt que par des traits.
- Les mots sont ceux de l'utilisateur et du glossaire, pas ceux de la base de données.

## Cohérence
- Couleurs, espacements, typographies et rayons viennent des jetons de la charte.
- Un même composant (bouton, champ, carte) a la même apparence et le même comportement partout.
- Au plus deux familles de caractères et une échelle de tailles réduite ; la couleur d'accent est réservée à l'action.

## États et retours
- ★ Chaque action donne un retour visible en moins de 100 ms (bouton pressé, chargement), un résultat ou une erreur ensuite.
- ★ Les erreurs disent ce qui ne va pas et comment corriger, à côté du champ concerné ; la saisie n'est jamais perdue.
- États vide, chargement, erreur, succès et contenu trop long prévus.

## Accessibilité (WCAG 2.1 AA)
- ★ Contraste du texte ≥ 4,5:1 (≥ 3:1 au-dessus de 24 px ou 19 px gras, et pour les icônes et bordures de champs).
- ★ Tout se fait au clavier, dans un ordre logique, avec un focus toujours visible ; aucun piège au clavier.
- ★ Chaque champ a une étiquette visible et liée (`label`), chaque image utile un texte alternatif, chaque bouton-icône un nom accessible.
- Cibles tactiles d'au moins 44 × 44 px, espacées.
- L'information ne passe jamais par la couleur seule (erreur = couleur + icône + texte).
- Lisible et utilisable à 200 % de zoom et sur 320 px de large, sans défilement horizontal.
- Langue de la page déclarée, titres hiérarchisés (`h1` unique, pas de niveau sauté), repères (`header`, `main`, `nav`, `footer`).
- Vérification outillée en plus : axe (ou Lighthouse accessibilité) sans erreur sur la recette.

## Mouvement
- Le mouvement explique (d'où vient un élément, ce qui a changé) ; il ne décore pas.
- Durées courtes : 150 à 250 ms pour un retour, 250 à 400 ms pour un changement d'écran ; sortie plus rapide que l'entrée.
- Courbes douces (`ease-out` à l'entrée, `ease-in` à la sortie) ; on anime `transform` et `opacity`, pas la taille ni la position en flux.
- ★ `prefers-reduced-motion` respecté : mouvements réduits à de simples fondus ou supprimés.
- Rien ne clignote plus de 3 fois par seconde ; rien ne bouge seul plus de 5 secondes sans moyen de l'arrêter.

## Performance ressentie
- Contenu principal visible rapidement sur mobile en 4G (images compressées, dimensionnées, chargées à la demande sous la ligne de flottaison).
- Pas de saut de mise en page au chargement (dimensions réservées pour images et encarts).
