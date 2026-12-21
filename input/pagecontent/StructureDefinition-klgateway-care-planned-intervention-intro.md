### Scope and usage
The PlannedIntervention may be instantiated whenever an intervention is planned for a citizen in Danish municipalities. PlannedIntervention is used for planning ahead. When the intervention is acute or otherwise not planned, use CompletedIntervention instead. `CarePlan.subject` is mandatory and must reference the citizen (`KLGatewayCareCitizen`) included in the delivery report.

`CarePlan.activity.detail.code` is mandatory and holds the intervention code. It must contain a level 2 intervention code from FSIII (`FSIIICareInterventions`) in `CarePlan.activity.detail.code.coding:level2`, and may additionally contain a locally defined level 3 intervention code (`LocallyDefinedInterventions`) in the optional must-support `CarePlan.activity.detail.code.coding:level3`.

It is important to distinguish correctly between the dates and times stated in the model. `CarePlan.period.start` is mandatory and states when the PlannedIntervention is authorized (bevillingstid). `CarePlan.period.end` is the planned end date, unless the date has already occurred and `CarePlan.status` is "completed", in which case it is the actual end date. `CarePlan.period.end` is optional, except when the citizen is deceased (`Patient.deceasedBoolean` is `true`), in which case all planned interventions in the delivery report must have `CarePlan.period.end` populated.

`CarePlan.status` and `CarePlan.intent` are mandatory in the FHIR CarePlan resource. `CarePlan.intent` is always fixed to "plan" in this implementation guide. `CarePlan.status` should be either "unknown", "entered-in-error", or the status of the intervention at the time of reporting. Note that the meaning of "active" is "ready to be acted upon", so it does not signify that the first activity has occurred.

`CarePlan.activity.detail.status` is also mandatory, and all the statuses in the FHIR ValueSet may be used; however, "unknown" is permitted from the time when the intervention occurs in the record until its completion. It is recommended not to use "entered-in-error" here; if the CarePlan is entered-in-error, use `CarePlan.status`.

Delivery of a PlannedIntervention (as well as any follow-up related to it) is documented using GeneralEncounter, which holds a reference to the PlannedIntervention in `Encounter.extension:basedOnIntervention`.

`CarePlan.activity.detail.reasonReference` holds the link between conditions (`KLGatewayCareCondition` included in the delivery report) and interventions, which is mandatory in FSIII, but optional (must support) in this context to allow reporting of interventions not yet linked to a reason. It must contain all conditions known to be addressed by this intervention.

`CarePlan.activity.detail.extension:deliveryType` is optional and can be used to state how interventions are delivered, using codes from `DeliveryTypes`. Valid values are "individual", "group based", "delivered using a robot", and "delivered using digital solutions". Note that more than one code may apply to one intervention, e.g., cleaning may be done partially by a robot vacuum cleaner and partially by a person. In this case, use both "individual" and "delivered using a robot".

### Conversions between Danish information model and FHIR-profile

Nedenstående tabel oversætter mellem de attributter, der er defineret i den fælleskommunale informationsmodel (FKI), definerer kort den enkelte attribut på dansk og specificerer, hvilke af FHIR-profilens attributter der skal bruges til specifikation af indholdet.

{:class="grid"}
|   FKI-attribut      | Definition        | FHIR  |
| ------------- |-------------| -----|
|indsatskode|Udtrykker, hvilken klasse indsatsen tilhører.|CarePlan.activity.detail.code.coding|
|indsatsbevillingstid|Tidspunktet for, hvornår indsatsen er bevilget.|CarePlan.period.start|
|indsatsafslutningstid|Tidspunktet for, hvornår indsatsen er afsluttet eller planlægges afsluttet.|CarePlan.period.end|
|indsatsstatus|Indikerer, om indsatsplanen er klar til at blive handlet på, om dokumentationen repræsenterer en fremtidig intention eller er historisk.|CarePlan.status|
|indsatshensigt|Indikerer niveauet af autorisation, og hvor langt i planlægningen indsatsen er.|CarePlan.intent|
|indsatssubjekt|Den borger, som den planlagte indsats retter sig mod.|CarePlan.subject|
|indsatsbegrundelse|Tilstand, som indsatsen rettes mod.|CarePlan.activity.detail.reasonReference|
|indsatsAktivitetsstatus|Indikerer, om indsatsen er igangsat, eller om den ikke er startet eller er færdiggjort.|CarePlan.activity.detail.status|
|indsatsLeveringstype|Type, der beskriver, hvordan indsatsen leveres.|CarePlan.activity.detail.extension:deliveryType|