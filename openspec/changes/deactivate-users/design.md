# Design

## Context

Voir `proposal.md`. Deux points existants concentrent le comportement :

- Devise appelle `active_for_authentication?` à chaque fois qu'un compte est posé dans Warden (connexion et relecture de session) ; `Managers::SessionsController` le teste aussi pour les liens de connexion.
- `Campaign#accepting_answers?` est la seule porte d'entrée des réponses (formulaire, `save_answers`, `submit!`, renvoi d'invitation).

## Goals / Non-Goals

**Goals:** un état réversible porté par le seul compte ; aucune écriture sur les campagnes.

**Non-Goals:** historique ou motif des désactivations ; gel des échéances ; blocage des e-mails de réinitialisation et d'activation.

## Decisions

### `managers.deactivated_at`
Date nullable ; `deactivated?` vaut `deactivated_at.present?`.
Écartés : un booléen (perd la date) ; clôturer les campagnes à la désactivation (la clôture est irréversible).

### Connexion : surcharger `active_for_authentication?` et `inactive_message`
`super && !deactivated?`, et le message `:deactivated` (clé `devise.failure.deactivated`) prioritaire sur « non activé ». Toutes les voies d'ouverture de session passent par là.
Écarté : un `before_action` maison, qui manquerait les contrôleurs de Devise.

### Sessions antérieures : `managers.reactivated_at` dans `authenticatable_salt`
Sans cela, une session restée inactive redeviendrait valable à la réactivation. La session et le cookie « Se souvenir de moi » sont tous deux comparés à `authenticatable_salt` : y ajouter `reactivated_at` les invalide. Tant que `reactivated_at` est nul, le sel reste celui de Devise, donc personne n'est déconnecté au déploiement.
Écartés : `forget_me!` (ne couvre pas la session) ; une table de sessions (disproportionné).

Les liens de connexion du compte sont supprimés à la désactivation.

### Réponses : `accepting_answers?` inclut le manager actif
`running? && deadline_on >= Date.current && !manager.deactivated?`. Une méthode `suspended?` (en cours, dans les délais, manager désactivé) sert au formulaire sondé pour choisir entre « suspendues » et « terminée », y compris dans le refus d'un envoi.

### Routes et actions
`PATCH /admin/users/:id/deactivate` et `/reactivate`, dans `Admin::UsersController` (garde Admin héritée). Les deux sont idempotentes. La logique (`deactivate!`, `reactivate!`) est dans `Manager` ; `reactivate!` ne fait rien sur un compte actif, pour ne pas couper sa session.

### Interface
Badge « Désactivé » dans la colonne Rôle, cumulable avec « Non confirmé ». La confirmation est en ton neutre (action réversible), icône `lock`.

## Risks / Trade-offs

- [Un autre chemin de réponse ignore `accepting_answers?` à l'avenir] → tests au niveau des requêtes `patch` et `post soumettre`.
- [La réinitialisation du mot de passe change le mot de passe puis tente une connexion] → le refus vient du hook de Devise ; à couvrir par un test.
- [Un navigateur où un compte désactivé est resté connecté est redirigé vers la connexion, même depuis une page publique] → une seule fois, comportement standard de Devise, accepté.
- [Le sondé ne sait pas quand la suspension finira] → accepté, rien n'est promis.

## Migration Plan

Une migration ajoute les deux colonnes, sans reprise de données. Retour arrière : annuler la migration réactive de fait tous les comptes désactivés.
