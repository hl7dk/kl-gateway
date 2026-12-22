Alias: $SnomedCT = http://snomed.info/sct

Profile: KLGatewayCareFollowUpObservation
Parent: Observation
Id: klgateway-care-follow-up-observation
Title: "CareFollowUpObservation"
Description: "Structured result or outcome of a follow-up."
* identifier ..0
* basedOn ..0
* partOf ..0
* category ..0
* status ^definition = "The status of the result value. Shall be final or entered-in-error."
* code.coding 1..1
* code.coding = $SnomedCT#712744002
* subject 1..1
* subject only Reference(klgateway-care-citizen)
* subject ^type.aggregation = #bundled
* focus 1..
* focus only Reference(KLGatewayCareCondition)
* focus ^type.aggregation = #bundled
* encounter 0..0
* effective[x] 1..1
* effective[x] only dateTime
* issued ..0
* performer ..0
* value[x] 1..1
* value[x] only CodeableConcept
* value[x] from FollowUpCodesFSIII (required)
* dataAbsentReason ..0
* interpretation ..0
* note ..0
* bodySite ..0
* method ..0
* specimen ..0
* device ..0
* referenceRange ..0
* hasMember 0..0
* derivedFrom ..0
* component ..0
* obeys gateway-care-follow-up-1
* obeys klgateway-focus-must-be-home-care-condition

//Danish descriptions
* code.coding ^short = "[DK] opfølgningskode"
* value[x].coding ^short = "[DK] opfølgningsresultatStruktureret"
* focus ^short = "[DK] opfølgningsfokus"
* subject ^short = "[DK] opfølgningssubjekt"
* effective[x] ^short = "[DK] opfølgningstid"
* status ^short = "[DK] opfølgningsstatus"

Invariant: gateway-care-follow-up-1
Description: "A follow-up observation resource shall have status final or entered-in-error"
Severity: #error
Expression: "status = 'final' or status = 'entered-in-error'"

Invariant: klgateway-focus-must-be-home-care-condition
Description: "A follow-up observation is only allowed to focus on home care conditions"
Severity: #error
Expression: "focus.all(resolve().code.coding.memberOf('http://fhir.kl.dk/gateway/ValueSet/ConditionCodesHomeCare'))"


Instance: VaskeSigFortsaettes
InstanceOf: KLGatewayCareFollowUpObservation
Description: "Follow-up observation documenting that focus on ability to wash himself should be continued for the test person"
* status = #final
* code = $SnomedCT#712744002
* subject = Reference(TestPerson)
* focus = Reference(PersonligPlejeLetteBegraensninger)
* effectiveDateTime = 2020-08-14
* valueCodeableConcept = $FSIII#9c90b0e5-9c0a-4b72-a18c-76cd6d6c6213

// Instance: DagligeAktiviteterFortsaettes
// InstanceOf: KLGatewayCareFollowUpObservation
// Description: "Follow-up observation documenting that focus on daily activities should be continued for the test person. Expected to produce a validation error because it focuses on a nursing condition."
// * status = #final
// * code = $SnomedCT#712744002
// * subject = Reference(TestPerson)
// * focus = Reference(ProblemerMedDagligeAktiviteter)
// * effectiveDateTime = 2020-08-14
// * valueCodeableConcept = $FSIII#9c90b0e5-9c0a-4b72-a18c-76cd6d6c6213

