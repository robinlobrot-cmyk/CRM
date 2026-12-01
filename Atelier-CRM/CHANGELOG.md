# Journal des versions — Atelier (CRM de Maëlys Lainé)

Numérotation : **MAJEUR.MINEUR.CORRECTIF**
- **MAJEUR** : changement profond (ex. 2.0.0 : passage en ligne).
- **MINEUR** : nouvelle fonction (ex. 2.1.0).
- **CORRECTIF** : petit ajustement ou correction (ex. 2.0.1).

Chaque version est archivée dans `versions/atelier-vX.Y.Z.html`.

---

## 2.1.0 — 1er décembre 2026
- Événements : statut modifiable directement dans la liste, sur chaque ligne, sans ouvrir l'événement. Le changement est noté dans le journal et déclenche les automatisations, comme depuis la fiche.
- Événements : les événements terminés et annulés sont masqués par défaut, avec la case « Masquer les terminés et annulés ». Le compteur indique combien sont masqués. Choisir un statut dans le filtre l'emporte sur la case.
- Un numéro de version remplace la mention « itération » en bas du menu. Les sauvegardes indiquent aussi la version de l'application.

## 2.0.1 — 1er décembre 2026
- Statuts d'événement : ajout de « Sélection des photos en cours » et « Retouches en cours », suppression de « Livraison en cours ».
- Les événements encore en « Livraison en cours » s'affichent en « Retouches en cours ». Il en va de même pour les automatisations rattachées à ce statut et pour les imports Excel.
- Statistiques : les deux nouveaux statuts comptent comme prestations réalisées.

## 2.0.0 — 24 novembre 2026 — Version en ligne
- Mise en ligne sur GitHub Pages, données synchronisées via Supabase (hébergement à Paris).
- Écran de connexion, réservé aux comptes autorisés.
- Synchronisation automatique entre appareils. L'application fonctionne hors ligne, puis renvoie les modifications au retour du réseau.
- Si deux appareils modifient les mêmes données, elles sont fusionnées fiche par fiche, sans rien écraser.
- Pastille d'état de la synchronisation. Carte « Synchronisation en ligne » dans Paramétrage › Sauvegarde.
- Installation sur l'écran d'accueil de l'iPhone (nom « Atelier », icône).
- Ouverte comme simple fichier sur l'ordinateur, l'application fonctionne comme avant, sans connexion.

## 1.13.0 — 12 novembre 2026
- Fiche événement modifiable directement (titre, prestation, date, montant, acompte, notes), avec enregistrement automatique.

## 1.12.0 — 12 novembre 2026
- Acompte sur chaque événement : montant, case « versé » et reste à charge calculé.

## 1.11.0 — 3 novembre 2026
- Onglet Statistiques : indicateurs, périodes, comparaison avec l'année précédente.

## 1.10.0 — 3 novembre 2026
- Import Excel d'événements en masse.

## 1.9.0 — 3 novembre 2026
- Adresse postale sur les fiches contacts. Import Excel de contacts.

## 1.8.0 — 3 novembre 2026
- Journal des logs : toutes les actions horodatées.

## 1.7.0 — 3 novembre 2026
- Tableau de bord : seulement les prochaines séances et les prochains rendez-vous.

## 1.6.0 — 3 novembre 2026
- Nouvelle identité visuelle inspirée de l'Instagram de Maëlys, avec ses photos.

## 1.5.0 — 3 novembre 2026
- Sauvegarde, restauration, export CSV et protection des données.

## 1.4.0 — 3 novembre 2026
- Tableau de bord.

## 1.3.0 — 3 novembre 2026
- Calendrier et rendez-vous.

## 1.2.0 — 3 novembre 2026
- Automatisations des tâches et onglet Paramétrage.

## 1.1.0 — 3 novembre 2026
- Tâches.

## 1.0.0 — 3 novembre 2026
- Contacts et événements : historique des opérations, fiche contact, création d'un événement depuis un nouveau contact.
