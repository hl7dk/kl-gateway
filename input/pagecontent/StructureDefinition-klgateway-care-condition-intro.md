### Scope and usage
The Condition must be instantiated whenever a condition is found and registered for citizens in Danish municipalities. `Condition.subject` is mandatory and must reference the citizen (`KLGatewayCareCitizen`) included in the delivery report.

Conditions are always defined by the mandatory `Condition.code` (`Condition.code.coding`), which must originate from FSIII (`FSIIICareConditions`).

`Condition.severity.coding` has the functional level (FSIII funktionsniveau, `SeveritiesFSIII`) as valid values. `Condition.severity` is mandatory for home care conditions and not allowed for nursing conditions.

`Condition.recordedDate` is mandatory and is the date when the condition was first recorded, NOT the date when the problem was first known to be present.

`Condition.clinicalStatus` should be populated with the value "active" if the citizen has the condition, and "inactive" if the citizen no longer has the condition. `Condition.clinicalStatus` is mandatory except when `Condition.verificationStatus` is "entered-in-error" (in which case `Condition.clinicalStatus` must be omitted). `Condition.verificationStatus` must be populated with "entered-in-error" if the condition was entered in error; in other cases it should be "confirmed". If not populated, the condition is assumed to be "confirmed". It is a good idea to always provide `Condition.verificationStatus`.

Conditions are related to a professional context (through `Condition.code`). These are the different contexts in which code lists of conditions are formulated:

* Home nursing SUL §138 (FSIII)
* Home care SEL §83, 83a, 84, 86 (FSIII)

`Condition.category` is, in this implementation, used as a way to determine whether the condition is in focus in a professional context. In focus means that this condition is solely or partially the reason why interventions are performed in the professional context. If a condition is "in focus", `Condition.category` is populated with the value "problem-list-item". An empty `Condition.category` means that the focus has not been considered (if it is the first version of a condition). If the latter is the case, it might be difficult to determine whether a condition has been ended.

Ending a condition means that the condition falls out of focus in a professional context, e.g., if the citizen moves or another professional group takes over the care for the citizen. This does not necessarily mean that the citizen no longer has the condition. When a condition is ended, `Condition.category` loses its "problem-list-item" flag. The idea is to state that from a citizen viewpoint, the condition has not necessarily changed, but in this professional context it is no longer in focus. It follows that it is valid to close a condition with `Condition.clinicalStatus` set to "active" and an empty `Condition.category`.

Condition follow-up is documented using GeneralEncounter, which holds a reference to the Condition in `Encounter.reasonReference`.

### Conversions between Danish information model and FHIR-profile

Nedenstående tabel oversætter mellem de attributter, der er defineret i den fælleskommunale informationsmodel (FKI), definerer kort den enkelte attribut på dansk og specificerer, hvilke af FHIR-profilens attributter der skal bruges til specifikation af indholdet.

{:class="grid"}
|   FKI-attribut      | Definition        | FHIR  |
| ------------- |-------------| -----|
|tilstandskode|Udtrykker, hvilken klasse tilstanden tilhører.|Condition.code.coding|
|tilstandssværhedsgrad|Klasse, der udtrykker tilstandens sværhedsgrad (funktionsniveau).|Condition.severity.coding|
|tilstandsstatus|Klasse, der udtrykker en status for, om tilstanden er til stede eller ej.|Condition.clinicalStatus og Condition.verificationStatus|
|tilstandsoprettelsestid|Tidsangivelse for, hvornår tilstanden først blev oprettet i journalen.|Condition.recordedDate|
|tilstandssubjekt|Den borger, som har tilstanden.|Condition.subject|
|tilstandsfokus|Klasse, der udtrykker, om en faggruppe har tilstanden i fokus for sine indsatser.|Condition.category.coding|