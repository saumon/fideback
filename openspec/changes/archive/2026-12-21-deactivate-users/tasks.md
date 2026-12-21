# Tasks

## 1. Compte désactivable

- [x] 1.1 Migration ajoutant `deactivated_at` et `reactivated_at` à `managers` ; vérifier que `bin/rails db:migrate` réussit et que `db/schema.rb` les contient
- [x] 1.2 Dans `Manager` : `deactivated?`, `deactivate!` (supprime les liens de connexion), `reactivate!`, surcharges `active_for_authentication?`, `inactive_message` et `authenticatable_salt` ; vérifier par `test/models/manager_test.rb` (idempotence, sel inchangé si jamais désactivé)
- [x] 1.3 Ajouter `devise.failure.deactivated` aux locales et vérifier par des tests d'intégration : mot de passe correct et incorrect, lien de connexion exigé ou déjà reçu, réinitialisation du mot de passe
- [x] 1.4 Vérifier par des tests d'intégration que la session et le cookie « Se souvenir de moi » sont refusés pendant la désactivation et après la réactivation, y compris sans requête entre les deux

## 2. Réponses suspendues

- [x] 2.1 Inclure le manager actif dans `Campaign#accepting_answers?` et ajouter `suspended?` ; vérifier par `test/models/campaign_test.rb` (en cours, échue, clôturée, réactivation)
- [x] 2.2 Afficher le message de suspension dans `respondent_forms/show` et au refus d'un envoi ; vérifier par `test/integration/respondent_forms_test.rb` (lecture seule, `patch` et soumission sans effet, déjà soumis, reprise après réactivation)

## 3. Écran des utilisateurs

- [x] 3.1 Routes et actions `deactivate` / `reactivate` dans `Admin::UsersController`, et mise à jour de son commentaire ; vérifier par `test/integration/admin_users_test.rb` (Admin, non Admin, anonyme, soi-même, compte supprimé, double action, aucun e-mail)
- [x] 3.2 Badge « Désactivé », boutons et confirmation dans la vue, style coloré et animé respectant `prefers-reduced-motion`, en tableau comme en fiche étroite ; vérifier par des tests d'intégration sur le contenu des lignes
- [x] 3.3 Test système : désactiver (annuler puis confirmer) et réactiver ; vérifier avec `bin/rails test:system`
- [x] 3.4 Mettre à jour la ligne « Liste des utilisateurs » du `README.md` et le Purpose de `openspec/specs/admin-users/spec.md` (qui exclut toute autre modification des comptes) ; vérifier à la relecture

## 4. Vérifications d'ensemble

- [x] 4.1 Lancer `bin/rails assets:clobber`, `bin/ci` et `bin/rails test:system`
- [x] 4.2 Essayer le parcours dans un navigateur, en largeurs bureau et mobile : désactivation, lien d'un sondé, connexion refusée, réactivation
