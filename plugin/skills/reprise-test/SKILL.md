---
name: reprise-test
description: Étape 7 de l'installation HellForge, puis chaque trimestre. Teste que le site peut être reconstruit depuis la Forge seule, sans toucher au site en ligne, et note le résultat dans la documentation. À utiliser pour « test de reprise », « étape 7 », ou un contrôle trimestriel.
---

# Étape 7 : test de reprise

Explique : « On vérifie qu'en cas de panne totale du serveur Site, la Forge suffit à tout reconstruire. Le site en ligne n'est pas touché. »

```bash
ssh forge 'sudo bash -s' < scripts/reprise-test.sh
```
Lis le résultat : nombre de fichiers restaurés, configuration valide, durée. Le compte rendu est ajouté à la page « Reprise » de la documentation.

- Résultat OK : félicite, rappelle le prochain test dans 3 mois (propose de le noter dans l'agenda de la société).
- Résultat KO : n'essaie pas de corriger à l'aveugle. Lance `/hellforge:diagnostic` et propose de transmettre le compte rendu au prestataire.

Reprise réelle (serveur Site perdu) : ne la fais qu'avec l'accord explicite de la personne, en suivant la page « Reprise » de la documentation, idéalement avec le prestataire.
