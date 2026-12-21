# Spec Delta

## ADDED Requirements

### Requirement: Réponses suspendues pour un manager désactivé
Le système SHALL refuser tout enregistrement et toute soumission de réponses aux campagnes d'un manager désactivé. Sur une campagne en cours dont la date limite n'est pas dépassée, le formulaire SHALL indiquer « Les réponses à cette campagne sont suspendues », sans mentionner le compte du manager.

#### Scenario: Ouverture du lien
- **WHEN** un sondé ouvre son lien d'une campagne en cours d'un manager désactivé
- **THEN** il voit le message de suspension, ses réponses déjà enregistrées en lecture seule, et pas le message de campagne terminée

#### Scenario: Envoi d'un formulaire ouvert avant la désactivation
- **WHEN** un sondé enregistre ou soumet un formulaire resté ouvert
- **THEN** rien n'est enregistré, le statut du sondé et de la campagne ne change pas et le message de suspension s'affiche

#### Scenario: Déjà soumis
- **WHEN** un sondé ayant déjà soumis ouvre son lien
- **THEN** il voit qu'il a soumis ses réponses, sans message de suspension

#### Scenario: Campagne terminée
- **WHEN** la campagne est clôturée ou sa date limite dépassée
- **THEN** le formulaire indique que la campagne est terminée, et non suspendue

#### Scenario: Réactivation
- **WHEN** le manager est réactivé avant la date limite
- **THEN** le même lien permet de reprendre la saisie et de soumettre

#### Scenario: Échéance passée pendant la désactivation
- **WHEN** le manager est réactivé après la date limite
- **THEN** la campagne n'accepte pas de réponses
