# Inventaire des accès

Aucun mot de passe ici : ils sont dans le coffre. Cette page dit seulement **qui** a accès à **quoi**.

| Service | Titulaire | Qui d'autre y accède | Comment retirer l'accès |
|---|---|---|---|
| Compte OVH | La société (administrateur unique) | Prestataire : utilisateur IAM limité aux 2 VPS et à la zone DNS | Espace client OVH › Identités et accès › supprimer l'utilisateur |
| Serveurs (SSH) | Compte `levelup` (clé de l'ordinateur de la société) | Compte `prestataire` (clé du prestataire) | `sudo deluser --remove-home prestataire` sur chaque serveur |
| GitHub | Organisation de la société | Prestataire : membre | GitHub › organisation › People › retirer |
| Claude (abonnement Pro) | La société | — | claude.ai › Paramètres |
| Coffre | Compte de la société | — | — |
| Portail et documentation | Identifiant `levelup` | — | Relancer l'installation pour changer le mot de passe |
