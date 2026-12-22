### Scope and usage
FollowUpObservation is optional. It is used to document the result of a follow-up procedure, as described by FSIII. Follow-ups are documented using this profile, whether they are documented by suppliers during an intervention or by authorities at planned follow-ups.

Note that this profile is only allowed for home care and not for nursing.

`Observation.subject` is mandatory and must reference the citizen (`KLGatewayCareCitizen`) included in the delivery report.

`Observation.focus` is mandatory and must reference one or more evaluated home care conditions (`KLGatewayCareCondition`) included in the delivery report. Follow-up observations are only allowed to focus on home care conditions, not nursing conditions (enforced by the invariant `klgateway-focus-must-be-home-care-condition`).

`Observation.code.coding` is mandatory and fixed to a specific SNOMED CT code (`712744002`) that signifies that this is an evaluation of a care plan (evaluering af indsats i bred forstand).

`Observation.effectiveDateTime` is mandatory and holds the date and time when the follow-up was performed.

`Observation.valueCodeableConcept` is mandatory and holds the structured follow-up result according to FSIII (`FollowUpCodesFSIII`).

`Observation.status` is mandatory in the FHIR Observation resource and must be either "final" or "entered-in-error" (enforced by the invariant `gateway-care-follow-up-1`).

### Conversions between Danish information model and FHIR-profile

Nedenstående tabel oversætter mellem de attributter, der er defineret i den fælleskommunale informationsmodel (FKI), definerer kort den enkelte attribut på dansk og specificerer, hvilke af FHIR-profilens attributter der skal bruges til specifikation af indholdet.

{:class="grid"}
|   FKI-attribut      | Definition        | FHIR  |
| ------------- |-------------| -----|
|opfølgningskode|Klasse, der udtrykker, at der evalueres på den indsats, der er igangsat.|Observation.code.coding|
|opfølgningsresultatStruktureret|Struktureret resultat af opfølgningen.|Observation.valueCodeableConcept.coding|
|opfølgningsfokus|Den eller de tilstande, som opfølgningen vedrører.|Observation.focus|
|opfølgningssubjekt|Den borger, der er genstand for opfølgningen.|Observation.subject|
|opfølgningstid|Det tidspunkt, hvor opfølgningen er foretaget.|Observation.effectiveDateTime|
|opfølgningsstatus|Kode, der udtrykker, hvor i sin proces opfølgningen er.|Observation.status|