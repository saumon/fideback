# Spec Delta

## ADDED Requirements

### Requirement: Désactivation d'un manager
Le système SHALL proposer à l'Admin, sur la ligne de chaque manager actif autre que lui-même, une action « Désactiver » qui ne désactive le compte qu'après une confirmation explicite. La désactivation SHALL NOT supprimer ni modifier les campagnes, réponses et contacts du manager, et SHALL NOT envoyer d'e-mail.

#### Scenario: Désactivation confirmée
- **WHEN** l'Admin demande la désactivation d'un manager puis la confirme
- **THEN** l'écran des utilisateurs s'affiche avec une notice confirmant la désactivation et la ligne du manager porte le badge « Désactivé »

#### Scenario: Désactivation annulée
- **WHEN** l'Admin demande la désactivation d'un manager puis l'annule
- **THEN** le compte reste actif

#### Scenario: Confirmation annonçant les effets
- **WHEN** la confirmation de désactivation s'ouvre
- **THEN** elle annonce que la personne ne pourra plus se connecter, que les réponses à ses campagnes en cours seront suspendues et que rien n'est effacé

#### Scenario: Données conservées
- **WHEN** l'Admin désactive un manager qui a une campagne en cours avec des réponses
- **THEN** la campagne reste en cours et ses sondés, réponses et contacts sont intacts

### Requirement: Réactivation d'un manager
Le système SHALL proposer à l'Admin, sur la ligne de chaque manager désactivé, une action « Réactiver » à la place de « Désactiver », qui rend le compte actif sans confirmation et sans envoyer d'e-mail.

#### Scenario: Réactivation
- **WHEN** l'Admin réactive un manager désactivé
- **THEN** une notice le confirme, le badge « Désactivé » disparaît et le manager peut de nouveau se connecter

#### Scenario: Action déjà faite
- **WHEN** l'Admin demande depuis un second onglet de désactiver un compte déjà désactivé, ou de réactiver un compte déjà actif
- **THEN** le compte reste dans l'état demandé, sans erreur

### Requirement: Protection des actions de désactivation
Le système SHALL n'accepter une désactivation ou une réactivation que d'un Admin connecté, et SHALL NOT permettre à l'Admin de désactiver son propre compte.

#### Scenario: Manager non Admin
- **WHEN** un manager sans le rôle `admin` envoie une requête de désactivation ou de réactivation
- **THEN** la réponse est une page introuvable (404) et rien ne change

#### Scenario: Visiteur anonyme
- **WHEN** un visiteur non connecté envoie une requête de désactivation ou de réactivation
- **THEN** il est redirigé vers la page de connexion et rien ne change

#### Scenario: Son propre compte
- **WHEN** un Admin envoie une requête de désactivation visant son propre compte
- **THEN** elle est refusée avec un message d'erreur et son compte reste actif

#### Scenario: Pas d'action sur sa propre ligne
- **WHEN** un Admin ouvre l'écran des utilisateurs
- **THEN** sa ligne ne propose pas « Désactiver »

#### Scenario: Manager supprimé
- **WHEN** la requête vise un manager qui n'existe plus
- **THEN** la réponse est une page introuvable (404)

## MODIFIED Requirements

### Requirement: Actions de l'écran limitées
Le système SHALL limiter les actions de l'écran des utilisateurs à l'invitation de nouveaux managers, au suivi des invitations, à la désactivation, à la réactivation et à la suppression d'un manager, sans aucune autre action sur les comptes existants (pas de changement de rôle ni de modification), et SHALL y offrir un lien de retour vers l'écran « Administration ».

#### Scenario: Aucune action sur les comptes
- **WHEN** un Admin ouvre l'écran des utilisateurs
- **THEN** l'écran ne propose aucun changement de rôle ni aucune modification sur les comptes de la liste des managers, seulement la désactivation ou réactivation et la suppression des managers autres que l'Admin connecté

#### Scenario: Actions sur les invitations
- **WHEN** un Admin ouvre l'écran des utilisateurs
- **THEN** l'écran propose le bouton « Inviter un manager » et, pour chaque invitation non acceptée, « Renvoyer » et « Annuler »

#### Scenario: Retour à l'administration
- **WHEN** un Admin suit le lien de retour de l'écran des utilisateurs
- **THEN** l'écran « Administration » s'affiche
