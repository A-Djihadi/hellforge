# Sauvegardes chiffrées hors du VPS, reprise testée

Les sauvegardes sont faites par restic, chiffrées, vers un stockage objet hors du VPS (OVH Object Storage, au nom du client), vérifiées automatiquement chaque jour, avec un test de reprise guidé chaque trimestre. Une sauvegarde sur le même VPS ne protège ni d'une panne ni d'une perte de compte.
