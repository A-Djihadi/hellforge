# Bons et mauvais tests

## Un bon test
- Vérifie un **comportement** à travers l'interface publique, pas la façon dont c'est codé.
- Se lit comme une spécification : « un prospect peut envoyer le formulaire complet » dit exactement ce qui existe.
- Survit à une réécriture interne : si le code change sans que le comportement change, le test reste vert.
- Une seule idée vérifiée par test ; les valeurs attendues viennent d'une source indépendante (exemple chiffré, Excel du porteur, spécification).

```ts
// BON : comportement observable
test("un prospect complet est envoyé au CRM", async () => {
  const crm = faux CRM en mémoire();
  await envoyerFormulaire(formulaireComplet, { crm });
  expect(crm.prospects).toHaveLength(1);
});
```

## Les mauvais tests
- **Collé à l'implémentation** : simule des morceaux internes, teste des fonctions privées, vérifie en interrogeant la base au lieu de l'interface. Indice : il casse au moindre remaniement.
- **Tautologique** : recalcule l'attendu comme le code (`expect(total(a, b)).toBe(a + b)`) ; il ne peut jamais être en désaccord.
- **Tranches horizontales** : tous les tests d'abord, tout le code ensuite.

## Quand simuler (« mock »)
Seulement aux **frontières du système** : API externes (Notion, e-mail, paiement), temps et hasard, parfois la base ou le disque. Jamais tes propres modules.
Pour que ce soit simple, les dépendances externes sont **passées en paramètre** (pas créées à l'intérieur), et chaque opération externe a sa fonction dédiée (`creerProspect`, `envoyerMail`) plutôt qu'un « fetch » générique.
