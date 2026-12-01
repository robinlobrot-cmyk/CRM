# Atelier — CRM de Maëlys Lainé

Version en cours : **2.1.0**
Site : https://robinlobrot-cmyk.github.io/CRM/

## Contenu du dossier

| Élément | Rôle |
| --- | --- |
| `index.html` | La version en cours, celle à déposer sur GitHub. |
| `CHANGELOG.md` | Ce qui a changé à chaque version. |
| `versions/` | Toutes les versions archivées (`atelier-vX.Y.Z.html`). |
| `outils/supabase-installation.sql` | Les scripts lancés dans Supabase, pour mémoire. |
| `outils/reveil.yml` | Le « réveil » hebdomadaire de Supabase, copie du fichier `.github/workflows/reveil.yml` du dépôt GitHub. |
| `exemples/` | Modèles Excel pour importer des contacts et des événements. |

## Mettre en ligne une nouvelle version
1. Remplacez `index.html` de ce dossier par le nouveau fichier.
2. Copiez-le aussi dans `versions/` sous son numéro, par exemple `atelier-v2.2.0.html`.
3. Ajoutez sa ligne en haut de `CHANGELOG.md`.
4. Sur GitHub, dans le dépôt **CRM**, cliquez sur **Add file › Upload files**, déposez `index.html`, puis **Commit changes**.
5. Attendez 1 à 2 minutes, puis rechargez le site (Ctrl+F5 sur PC ; sur iPhone, fermez et rouvrez l'application).

Les données ne sont jamais touchées par une mise à jour : elles sont stockées en ligne (Supabase) et sur chaque appareil, pas dans le fichier.

## Revenir à une version précédente
1. Prenez le fichier voulu dans `versions/` et renommez une copie en `index.html`.
2. Déposez-la sur GitHub comme une mise à jour.

**Important :** ne remettez en ligne qu'une version **2.x**. Les versions 1.x n'ont pas la synchronisation : en ligne, chaque appareil n'aurait plus que ses propres données. Elles restent utilisables en local, en double-cliquant sur le fichier.

## Sécurité des données
- Téléchargez une sauvegarde environ une fois par mois (**Paramétrage › Sauvegarde**) et rangez-la ailleurs que sur l'ordinateur.
- Ne partagez jamais la clé `service_role` / `secret` de Supabase, ni les mots de passe.
- Si la base Supabase est en pause, ouvrez le projet sur supabase.com et cliquez sur **Resume project**.
