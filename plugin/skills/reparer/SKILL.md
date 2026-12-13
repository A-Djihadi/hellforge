---
name: reparer
description: Diagnostiquer et corriger un bug ou une lenteur avec méthode - boucle de vérification qui reproduit le problème, réduction, hypothèses réfutables, instrumentation, test de non-régression, nettoyage. À utiliser quand le porteur dit « ça ne marche pas », « c'est lent », « il y a une erreur ».
---

# Réparer

Règles de conversation : `../../references/porteur.md`. Adapté de `diagnosing-bugs` (Matt Pocock, MIT). Pour un problème de serveur (site injoignable, disque plein, sauvegarde en échec), commence par `/hellforge:diagnostic`.

**Caviarde** tout secret dans ce que tu montres (`<CAVIARDÉ>`) ; cite seulement les lignes utiles d'un log.

## 0. Comprendre le symptôme (avec le porteur)
Une seule question à la fois, jusqu'à savoir : **ce qu'il a fait, ce qu'il attendait, ce qu'il a vu**, où (prod, recette, quel navigateur), depuis quand. Demande une capture si possible. Crée ou complète l'issue `bug`.

## 1. Construire la boucle (l'essentiel du travail)
Un moyen **rapide, fiable et automatique** de voir le bug passer au rouge, par ordre de préférence : test automatisé à la bonne couture ; requête `curl` sur la recette ; script navigateur (Playwright) ; rejeu d'une requête capturée ; mini-banc d'essai ; boucle de 1 000 entrées aléatoires ; `git bisect run` entre une version saine et la version cassée.
La boucle doit montrer **le symptôme exact décrit par le porteur**, pas un autre problème voisin. Bug intermittent : augmente le taux de reproduction (répétitions, charge) jusqu'à ce qu'il soit exploitable.
**Interdit de théoriser avant d'avoir la boucle.** Si c'est impossible, dis-le, liste ce que tu as tenté et ce qu'il te faudrait (accès, données, capture).

## 2. Reproduire puis réduire
Lance la boucle, vois-la échouer. Puis retire un élément à la fois (données, étapes, configuration) tant que ça échoue encore : il ne reste que l'indispensable.

## 3. Hypothèses
3 à 5 hypothèses classées, chacune **réfutable** : « Si X est la cause, alors changer Y fera disparaître le bug. » Montre la liste au porteur en une phrase chacune (il sait peut-être « on a changé le formulaire hier »), sans attendre sa réponse pour avancer.

## 4. Instrumenter
Une sonde par prédiction, une variable à la fois. Débogueur d'abord, sinon logs ciblés marqués d'un préfixe unique (`[DEBUG-xxxx]`) pour les retirer d'un coup. Lenteur : mesure de référence d'abord, puis bissection ; on mesure avant de corriger.

## 5. Corriger avec un test de non-régression
Écris le test qui reproduit le bug **avant** la correction, à une couture qui exerce le vrai chemin du bug ; vérifie qu'il est rouge, corrige, vérifie qu'il passe au vert, et relance la boucle d'origine.

## 6. Nettoyer et expliquer
Retire tous les `[DEBUG-…]` et bancs jetables. PR courte via `construire` (recette, `relire`). Au porteur : la cause en une phrase, ce qui a été corrigé, et ce qui empêche le retour du bug. Si l'architecture a favorisé le bug (pas de bonne couture de test), propose un ticket `architecture`.

**Terminé quand** : la boucle d'origine est verte, le test de non-régression est dans la PR, les sondes sont retirées et le porteur a vérifié en recette.
