### Scope and usage
Goal is used to describe the expected functional level (FSIII forventet tilstand) for a home care condition.

`Goal.subject` is mandatory and must reference the citizen (`KLGatewayCareCitizen`) included in the delivery report.

`Goal.addresses` is mandatory and must reference the single home care condition (`KLGatewayCareCondition`) included in the delivery report that the goal addresses. Goals are only allowed to address home care conditions (`KLConditionCodesHomeCare`), not nursing conditions (enforced by the invariant `klgateway-adresses-must-be-home-care-condition`).

`Goal.category` is mandatory and fixed to the code for "FSIII tilstandsmål" (`KLGoalTypeCodes`).

`Goal.description` is mandatory and fixed to the FSIII code for "Tilstand forsvinder, mindskes eller forbliver uændret".

`Goal.startDate` is mandatory and holds the start date of the goal.

The expected functional level is described using the mandatory `Goal.target`. `Goal.target.measure` expresses the measurement method, which in this profile is fixed to the code for "funktionsevneniveau". `Goal.target.detailCodeableConcept` holds the expected severity code related to functioning (FSIII funktionsniveau, `KLSeveritiesFSIII`).

`Goal.lifecycleStatus` is mandatory in the FHIR Goal resource and has a binding to the FHIR lifecycle status ValueSet. It shall be "planned", "entered-in-error" (for corrections), or fit the current lifecycle status of the goal (e.g., "active" for active goals, or "completed" for goals that are either reached or no longer being pursued).

### Conversions between Danish information model and FHIR-profile

Nedenstående tabel oversætter mellem de attributter, der er defineret i den fælleskommunale informationsmodel (FKI), definerer kort den enkelte attribut på dansk og specificerer, hvilke af FHIR-profilens attributter der skal bruges til specifikation af indholdet.

{:class="grid"}
|   FKI-attribut      | Definition        | FHIR  |
| ------------- |-------------| -----|
|målstatus|Status for målet.|Goal.lifecycleStatus|
|målkategori|Klasse, der udtrykker, hvilket mål der er tale om.|Goal.category|
|målbeskrivelse|Beskrivelse af, hvad målet er.|Goal.description|
|målSubjekt|Den borger, som målet er opstillet for.|Goal.subject|
|målstart|Startdato for målet.|Goal.startDate|
|målMålemetode|Den type af observationer, der skal til for at følge med i dette mål.|Goal.target.measure|
|målSværhedsgrad|En klasse, der udtrykker en tilstands mål for sværhedsgrad.|Goal.target.detailCodeableConcept|
|målrelateret|Den tilstand, der er relevant for målet.|Goal.addresses|
