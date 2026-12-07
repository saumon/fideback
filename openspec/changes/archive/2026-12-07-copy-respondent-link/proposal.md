# Proposal

## Why

Quand un sondé n'a pas reçu l'e-mail d'invitation (filtre anti-spam, adresse erronée figée au lancement), renvoyer l'e-mail ne suffit pas et le manager n'a aucun moyen de lui transmettre son lien. Il doit pouvoir le copier et l'envoyer par un autre canal.

## What Changes

- Un bouton à icône « lien » sur la ligne de chaque sondé à qui une invitation peut être renvoyée (campagne en cours, date limite non dépassée, réponses non soumises).
- Avant la copie, la boîte de confirmation du site avertit que ce lien permet de répondre au nom du sondé.
- Après confirmation, le lien personnel (le même que dans l'e-mail) est copié et un toast le confirme ; si la copie est impossible, le lien est affiché pour être copié à la main.
- Copier le lien n'envoie rien et ne change pas la date de dernière invitation.

Hors périmètre : informer le sondé que son lien a été copié, journaliser les copies, régénérer ou révoquer un lien, corriger l'adresse d'un sondé après le lancement.

Risque accepté : le manager peut ouvrir le formulaire à la place du sondé, y lire ses brouillons et soumettre en son nom. La protection se limite à l'avertissement.

## Capabilities

### New Capabilities

Aucune.

### Modified Capabilities

- `feedback-campaigns`: le manager peut copier le lien personnel d'un sondé.
- `confirm-dialog`: la copie du lien d'un sondé rejoint les actions soumises à confirmation.

## Impact

- Page de campagne, boîte de confirmation (nouveau pictogramme), partiel et contrôleur des toasts (message créé sans rechargement), un contrôleur Stimulus, CSS.
- Aucune migration, aucune route, aucune dépendance nouvelle.
