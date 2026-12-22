### Scope and usage
In a Danish municipality setting, CompletedIntervention is used to describe which activities have been delivered (e.g., a visit from a nurse to a citizen's home where wound care is delivered). A CompletedIntervention always describes actual activities of one encounter. It should not be confused with PlannedIntervention, which describes the intention of activities, typically for several encounters.

In this implementation guide, it is only used for interventions delivered acutely or otherwise not planned at the time of delivery.

`Procedure.subject` is mandatory and must reference the citizen (`KLGatewayCareCitizen`) included in the delivery report.

`Procedure.code` is mandatory and holds the intervention code for the intervention that was carried out. It must contain a level 2 intervention code from FSIII (`FSIIICareInterventions`) in `Procedure.code.coding:level2`, and may additionally contain a locally defined level 3 intervention code (`LocallyDefinedInterventions`) in the optional must-support `Procedure.code.coding:level3`.

The start time of the delivery is mandatory and is documented in `Procedure.performedDateTime`.

`Procedure.reasonReference` is optional (must support) and references the conditions (`KLGatewayCareCondition` included in the delivery report) that are the reason for delivering the CompletedIntervention. It must contain all conditions known to be addressed by this intervention.

The encounter (`KLGatewayCareGeneralEncounter`) where the CompletedIntervention took place can be referenced in `Procedure.encounter`. This is optional.

`Procedure.status` is mandatory; use only the values "completed" and "entered-in-error".

### Conversions between Danish information model and FHIR-profile

Nedenstående tabel oversætter mellem de attributter, der er defineret i den fælleskommunale informationsmodel (FKI), definerer kort den enkelte attribut på dansk og specificerer, hvilke af FHIR-profilens attributter der skal bruges til specifikation af indholdet.

{:class="grid"}
|   FKI-attribut      | Definition        | FHIR  |
| ------------- |-------------| -----|
|leveretIndsatsSubjekt|Den borger, som indsatsen er leveret til.|Procedure.subject|
|leveretIndsatsKode|Klasse, der udtrykker, hvad den leverede indsats omhandler.|Procedure.code.coding|
|leveretIndsatsStart|Starttidspunkt for levering af indsatsen.|Procedure.performedDateTime|
|leveretIndsatsbegrundelse|Tilstand, som indsatsen rettes mod.|Procedure.reasonReference|
|leveretIndsatsKontakt|Den kontakt, hvor indsatsen leveres.|Procedure.encounter|
|leveretIndsatsstatus|Indikation af, hvor i det kliniske forløb indsatsen er.|Procedure.status|
