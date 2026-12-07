# Spec Delta

## ADDED Requirements

### Requirement: Copie du lien personnel d'un sondé
Le système SHALL proposer au manager propriétaire, par un bouton à icône « lien » nommé d'après le sondé, de copier le lien personnel d'un sondé qui n'a pas soumis, tant que la campagne est en cours et accepte des réponses. Le lien MUST être celui de l'e-mail d'invitation. La copie MUST NOT envoyer d'e-mail ni modifier la date de dernière invitation.

#### Scenario: Copie nominale
- **WHEN** un manager active le bouton « Copier le lien de Rose Sondée » puis confirme
- **THEN** le presse-papiers contient le lien de réponse envoyé à Rose et un toast « Lien de Rose Sondée copié. » s'affiche, sans rechargement de la page

#### Scenario: Aucun effet sur l'invitation
- **WHEN** un manager copie le lien d'un sondé
- **THEN** aucun e-mail n'est envoyé et la date de dernière invitation reste la même

#### Scenario: Sondé ayant déjà soumis
- **WHEN** un manager consulte la ligne d'un sondé qui a soumis ses réponses
- **THEN** ni le bouton ni le lien personnel de ce sondé ne figurent dans la page

#### Scenario: Campagne qui n'accepte plus de réponses
- **WHEN** un manager ouvre une campagne brouillon, clôturée ou dont la date limite est dépassée
- **THEN** ni le bouton ni les liens personnels ne figurent dans la page

#### Scenario: Campagne d'un autre manager
- **WHEN** un manager demande la page d'une campagne d'un autre manager
- **THEN** le système répond comme si la campagne n'existait pas et aucun lien n'est révélé

### Requirement: Avertissement avant la copie d'un lien
Le système SHALL demander confirmation avant de copier un lien personnel, en avertissant que ce lien permet de répondre au nom du sondé et qu'il ne doit être transmis qu'à lui.

#### Scenario: Avertissement affiché
- **WHEN** un manager active le bouton de copie du lien de Rose Sondée
- **THEN** la boîte demande « Copier le lien de Rose Sondée ? » et précise « Ce lien est personnel : il permet de répondre au nom de Rose Sondée. Ne le transmettez à personne d'autre. »

#### Scenario: Retrait
- **WHEN** le manager ferme la boîte sans confirmer
- **THEN** rien n'est copié et aucun toast ne s'affiche

### Requirement: Repli quand la copie est impossible
Le système SHALL, quand le navigateur ne permet pas d'écrire dans le presse-papiers, afficher le lien dans un champ en lecture seule, sélectionné, et le signaler par un message. Il MUST NOT annoncer une copie qui n'a pas eu lieu.

#### Scenario: Presse-papiers indisponible
- **WHEN** un manager confirme la copie dans un navigateur qui la refuse
- **THEN** le lien du sondé apparaît sélectionné dans sa ligne, avec le message « Copie impossible : copiez le lien affiché. »
