# Proposal

## Why

Le seul moyen pour l'Admin d'écarter un manager est aujourd'hui de le supprimer, ce qui efface définitivement ses campagnes et les réponses recueillies. Il lui faut un moyen réversible de couper l'accès d'un compte et de suspendre la collecte, sans rien perdre.

## What Changes

- Sur `/admin/users`, l'Admin peut « Désactiver » un manager (après confirmation) puis le « Réactiver ». Un badge « Désactivé » signale les comptes concernés. L'Admin ne peut pas se désactiver.
- Un manager désactivé ne peut plus se connecter par aucune voie (mot de passe, lien de connexion, « Se souvenir de moi », réinitialisation du mot de passe) et sa session ouverte est coupée. Le refus « compte désactivé » n'apparaît qu'après un mot de passe correct.
- Les campagnes en cours d'un manager désactivé n'acceptent plus de réponses. Le sondé lit que les réponses sont suspendues, sans mention du compte ; ses réponses enregistrées sont conservées.
- À la réactivation, la personne doit se reconnecter. Les liens des sondés sont les mêmes et les campagnes dont la date limite n'est pas dépassée acceptent de nouveau les réponses.
- Aucun e-mail n'est envoyé à la désactivation ni à la réactivation.

Hors périmètre : les demandes d'e-mail d'activation ou de réinitialisation du mot de passe restent inchangées (leurs liens ne permettent pas de se connecter) ; la date limite n'est ni gelée ni prolongée ; l'état des campagnes n'est pas modifié.

## Capabilities

### New Capabilities

Aucune.

### Modified Capabilities

- `admin-users`: désactivation et réactivation d'un manager, badge, actions autorisées sur l'écran.
- `manager-auth`: un compte désactivé ne se connecte plus et ses sessions antérieures ne sont plus valables.
- `feedback-submission`: suspension des réponses des campagnes d'un manager désactivé.
- `confirm-dialog`: la désactivation s'ajoute aux actions qui demandent une confirmation.

## Impact

- Base de données : deux colonnes de date sur `managers` (migration sans reprise de données).
- Code : `Manager`, `Campaign#accepting_answers?`, routes et contrôleur `admin/users`, vue des utilisateurs, formulaire sondé, locales Devise, feuille de style.
- Aucune nouvelle dépendance.
