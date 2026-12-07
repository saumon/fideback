# Tasks

## 1. Toasts sans rechargement

- [x] 1.1 Dans `layouts/_toasts`, toujours rendre la section, ajouter le `<template>` de toast et déplacer `data-turbo-temporary` sur les toasts ; vérifier que `test/views/toasts_partial_test.rb` passe (le template ne doit pas compter comme un toast)
- [x] 1.2 Faire écouter `toasts:add` au contrôleur `toasts`, via `show` ; vérifier qu'une section vide ne se voit pas et ne bloque aucun clic, sur les espaces manager et sondé

## 2. Bouton de copie

- [x] 2.1 Ajouter le pictogramme `link` à `layouts/_confirm_dialog`
- [x] 2.2 Dans `campaigns/show`, ajouter à côté de « Renvoyer » le bouton à icône, le champ de repli masqué et le lien construit avec les options d'URL des e-mails, pour les seuls sondés `invitable?`
- [x] 2.3 Créer `copy_link_controller.js` : confirmation, copie, toast de succès, repli
- [x] 2.4 Styler le bouton (coloré, animé, `prefers-reduced-motion` respecté, cible tactile d'au moins 2,5rem) et le champ de repli, en tableau comme en fiche étroite

## 3. Tests et vérifications

- [x] 3.1 Tests d'intégration : bouton et lien identique à celui de l'e-mail pour un sondé invitable ; absents s'il a soumis, ou si la campagne est brouillon, clôturée ou échue
- [x] 3.2 Test système avec `navigator.clipboard.writeText` simulé : avertissement, retrait sans copie, copie et toast, date d'invitation inchangée, repli quand l'écriture échoue
- [x] 3.3 Test système : le toast de copie s'affiche aussi après un retour arrière sur la page de la campagne
- [x] 3.4 Lancer `bin/rails assets:clobber`, `bin/ci` et `bin/rails test:system`, puis essayer la copie réelle dans un navigateur à largeurs bureau et mobile
