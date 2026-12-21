# Spec Delta

## MODIFIED Requirements

### Requirement: Actions concernées
Le système SHALL passer par cette boîte pour toutes les actions qui demandent une confirmation : lancement, clôture et suppression d'une campagne, renvoi d'une invitation à un sondé ou à un manager invité, copie du lien personnel d'un sondé, annulation d'une invitation, désactivation d'un manager, soumission définitive des réponses et suppression du compte.

#### Scenario: Renvoi à un sondé
- **WHEN** un manager clique sur « Renvoyer » à côté d'un sondé
- **THEN** la boîte demande « Renvoyer l'invitation à » suivi du nom du sondé

#### Scenario: Annulation d'une invitation de manager
- **WHEN** l'Admin clique sur « Annuler » à côté d'une invitation en attente
- **THEN** la boîte demande « Annuler l'invitation de » suivi du nom de l'invité

#### Scenario: Copie du lien d'un sondé
- **WHEN** un manager active le bouton à icône « lien » à côté d'un sondé
- **THEN** la boîte demande « Copier le lien de » suivi du nom du sondé, en ton neutre, avec un bouton de confirmation « Copier le lien »

#### Scenario: Désactivation d'un manager
- **WHEN** l'Admin clique sur « Désactiver » à côté d'un manager
- **THEN** la boîte demande « Désactiver » suivi du nom du manager, en ton neutre, avec un bouton de confirmation « Désactiver »
