---
name: forge-installer
description: Étape 3 de l'installation HellForge. Installe la Forge (portail, coffre Vaultwarden, documentation, Grafana, alertes ntfy, surveillance) et prépare le serveur Site (HTTPS, page d'attente, compte de déploiement). Aussi pour mettre à jour la Forge après une évolution du kit.
---

# Étape 3 : installer la Forge et préparer le Site

Règles habituelles : français simple, **aucun secret dans la conversation**, confirmation avant tout ce qui est irréversible.
Lis `~/forge-vulcain/instance/config.env`. Vérifie d'abord que les sous-domaines répondent (`nslookup coffre.<domaine>`) ; sinon, attends (la propagation DNS peut prendre jusqu'à une heure).

## A. Installer la Forge
```bash
cd <dossier de cette skill>/../..   # racine du plugin
scp -r templates/forge forge:/tmp/forge-modele
scp -r scripts forge:/tmp/forge-modele/scripts
scp ~/forge-vulcain/instance/config.env forge:/tmp/forge-modele/.env.instance
ssh forge 'sudo bash /tmp/forge-modele/scripts/installer-forge.sh'
```
Le script génère sur le serveur les accès du portail, le sujet des alertes et le mot de passe des sauvegardes, **sans les afficher**.

## B. Créer le compte du coffre (la personne le fait elle-même)
1. Elle ouvre `https://coffre.<domaine>`, « Créer un compte », avec l'adresse e-mail de la société et un **mot de passe maître** qu'elle choisit et note sur papier, rangé en lieu sûr. Insiste : sans lui, le coffre est perdu.
2. Elle installe l'appli **Bitwarden** sur son téléphone, réglée sur le serveur auto-hébergé `https://coffre.<domaine>`.
3. Une fois son compte créé, ferme les inscriptions : ajoute `COFFRE_INSCRIPTIONS=false` à `/tmp/forge-modele/.env.instance` (via ssh) puis relance `installer-forge.sh`.

## C. Ranger les accès générés (la personne le fait elle-même)
Demande-lui d'ouvrir un terminal **séparé** (pas dans Claude) et de taper :
`ssh forge sudo cat /opt/forge/.secrets/A-RANGER.txt`
Elle copie chaque élément dans le coffre, puis tape la commande de suppression indiquée en haut du fichier. Tu ne lis jamais ce fichier toi-même.

## D. Grafana et alertes
- `https://suivi.<domaine>` : identifiant `admin`, mot de passe `admin`, Grafana demande aussitôt d'en choisir un nouveau ; elle le range dans le coffre.
- Téléphone : appli **ntfy**, « S'abonner », serveur `https://alertes.<domaine>`, sujet = celui rangé dans le coffre. Teste : `ssh forge 'sudo /usr/local/sbin/hellforge-surveiller'` (aucune alerte si tout va bien).
- Portail : `https://forge.<domaine>`, puis « Ajouter à l'écran d'accueil » sur le téléphone.

## E. Préparer le serveur Site
```bash
scp -r templates/site site:/tmp/site-modele
scp ~/forge-vulcain/instance/config.env site:/tmp/site-modele/.env.instance
ssh site 'sudo bash -s' < scripts/preparer-site.sh
```
Vérifie `curl -I https://<DOMAINE_SITE>` (code 200).

Fin : récapitule les adresses (portail, coffre, doc, suivi, alertes) et propose `/hellforge:sauvegardes`.
