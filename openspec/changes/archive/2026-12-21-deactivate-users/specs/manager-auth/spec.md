# Spec Delta

## ADDED Requirements

### Requirement: Connexion refusée à un compte désactivé
Le système SHALL refuser toute ouverture de session à un compte désactivé, sans révéler à un tiers l'état du compte.

#### Scenario: Bon mot de passe
- **WHEN** un manager désactivé soumet son e-mail et son mot de passe corrects
- **THEN** il reste non connecté et un message indique que son compte est désactivé

#### Scenario: Mauvais mot de passe
- **WHEN** quelqu'un soumet l'e-mail d'un compte désactivé avec un mot de passe incorrect
- **THEN** le message est le message générique des identifiants invalides

#### Scenario: Connexion par lien unique exigée
- **WHEN** un manager désactivé soumet ses identifiants corrects alors que la connexion par lien unique est activée
- **THEN** il est refusé et aucun lien de connexion n'est envoyé

#### Scenario: Lien de connexion déjà reçu
- **WHEN** un manager désactivé suit un lien de connexion reçu avant sa désactivation, y compris après sa réactivation
- **THEN** aucune session n'est ouverte

#### Scenario: Réinitialisation du mot de passe
- **WHEN** un manager désactivé choisit un nouveau mot de passe par le lien de réinitialisation
- **THEN** aucune session n'est ouverte

### Requirement: Sessions coupées par la désactivation
Le système SHALL cesser de reconnaître les sessions et les cookies « Se souvenir de moi » ouverts avant la désactivation d'un compte, pendant la désactivation comme après la réactivation.

#### Scenario: Session ouverte
- **WHEN** un manager connecté est désactivé puis demande une page réservée aux managers
- **THEN** il est redirigé vers la page de connexion

#### Scenario: Session restée inactive jusqu'à la réactivation
- **WHEN** un manager est désactivé puis réactivé sans avoir demandé de page entre-temps
- **THEN** sa session et son cookie antérieurs ne donnent plus accès et il doit se reconnecter

#### Scenario: Autres comptes
- **WHEN** la fonctionnalité est mise en production
- **THEN** les sessions des comptes jamais désactivés restent ouvertes
