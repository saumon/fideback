# Design

## Context

- La page `campaigns/show` propose « Renvoyer » quand `respondent.invitable?` ; l'e-mail construit le lien avec `respondent_form_url(token:)`.
- La boîte de confirmation est branchée sur `Turbo.config.forms.confirm(message, formulaire, bouton)`, aujourd'hui appelée par des envois de formulaire.
- Les toasts ne viennent que du flash : sans message, `layouts/_toasts` ne rend rien. La section porte `data-turbo-temporary`.

## Goals / Non-Goals

**Goals:** réutiliser la boîte et les toasts existants, sans requête serveur au clic.

**Non-Goals:** voir « Hors périmètre » dans proposal.md.

## Decisions

### Le lien est rendu dans la page
La vue place le lien dans un attribut de la ligne, uniquement pour les sondés `invitable?`. Alternative écartée : une route qui le renvoie au clic. Elle ne protège pas davantage contre le manager, qui y a droit, et intercale une requête entre le geste et l'écriture au presse-papiers.

### Même base d'URL que l'e-mail
La vue appelle `respondent_form_url` avec `ActionMailer::Base.default_url_options`, et non l'hôte de la requête : un manager passé par une autre adresse copierait sinon un lien différent, peut-être injoignable.

### Contrôleur `copy-link` et boîte existante
Un `button type="button"` (hors formulaire) appelle `Turbo.config.forms.confirm(titre, null, bouton)`, puis `navigator.clipboard.writeText` si la promesse vaut true. La boîte lit déjà `data-turbo-confirm-detail` et `-icon` sur le bouton et tire le libellé de confirmation de son texte : le bouton contient « Copier le lien » en `visually-hidden`, avec `aria-label="Copier le lien de <nom>"`. Seul ajout à la boîte : le pictogramme `link`. Alternative écartée : une seconde boîte.

Le bouton est rendu `hidden` et révélé par le contrôleur : sans JavaScript, il ne ferait rien.

### Toasts créés dans le navigateur
- La section `.toasts` est toujours rendue, même vide ; `data-turbo-temporary` passe sur chaque toast, sinon Turbo retirerait la section des pages restaurées.
- Le partiel fournit un `<template>` de toast ; le contrôleur `toasts` écoute un événement `toasts:add` (type, message) et passe par son `show` (minuteur, limite, annonce).

Alternative écartée : construire un toast dans `copy-link`, qui dupliquerait le balisage et la logique.

### Repli
Si `navigator.clipboard` est absent (contexte non sécurisé) ou si l'écriture échoue, le contrôleur révèle un champ `readonly` dans la cellule d'action, le sélectionne et émet un toast d'avertissement.

## Risks / Trade-offs

- Le manager peut répondre à la place du sondé → risque accepté, avertissement avant la copie.
- Les jetons figurent dans le HTML de la page du manager → limité à sa page authentifiée et aux sondés `invitable?`.
- Un navigateur peut juger le geste trop ancien après la boîte (l'écriture exige une activation récente) → le repli couvre ce cas ; à essayer sur Safari ou iOS si disponible.
- Le sondé soumet après l'affichage de la page → le lien copié ouvre un formulaire en lecture seule, sans conséquence.
