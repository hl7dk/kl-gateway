Profile: KLGatewayCareDeliveryReport
Parent: Bundle
Id: klgateway-care-delivery-report
Title: "CareDeliveryReport"
Description: "Delivery report to deliver for each citizen."
* identifier ..0
* type = #collection
* timestamp 1..1
* total ..0
* link ..0
* entry.resource 1..1
* entry.resource only
    KLGatewayCareCitizen or
    KLGatewayCareCondition or
    KLGatewayCareGoal or
    KLGatewayCarePlannedIntervention or
    KLGatewayCareCompletedIntervention or
    Observation or // KLGatewayCareFollowUpObservation
    KLGatewayCareGeneralEncounter
* entry.resource ^short = "Content constrained to known profiles (see also constraint gateway-care-report-1)"
* entry.search ..0
* entry.request ..0
* entry.response ..0
* signature ..0
* obeys gateway-care-report-1
* obeys klgateway-deceased-planned-intervention-period-end


Invariant: gateway-care-report-1
Description: "All observation resources shall conform to klgateway-care-follow-up-observation"
Severity: #error
Expression: "entry.select(resource as Observation).all(
    $this.conformsTo('http://fhir.kl.dk/gateway/StructureDefinition/klgateway-care-follow-up-observation'))"

Invariant: klgateway-deceased-planned-intervention-period-end
Description: "If a citizen is deceased, all planned interventions (CarePlan) must have a period.end populated"
Severity: #error
Expression: "entry.select(resource as Patient).where(deceased.ofType(boolean) = true).exists() implies
    entry.select(resource as CarePlan).all(period.end.exists())"

Instance: TestPersonReport
InstanceOf: KLGatewayCareDeliveryReport
Description: "Example of a delivery report for the test person"
* type = #collection
* timestamp = 2020-08-14T00:00:00Z
* entry[+].fullUrl = "https://test.fhir.dk/Patient/TestPerson"
* entry[=].resource = TestPerson
* entry[+].fullUrl = "https://test.fhir.dk/Condition/PersonligPlejeLetteBegraensninger"
* entry[=].resource = PersonligPlejeLetteBegraensninger 
* entry[+].fullUrl = "https://test.fhir.dk/Goal/ForventetIngenBegraensninger"
* entry[=].resource = ForventetIngenBegraensninger
* entry[+].fullUrl = "https://test.fhir.dk/Condition/ProblemerMedDagligeAktiviteter"
* entry[=].resource = ProblemerMedDagligeAktiviteter
* entry[+].fullUrl = "https://test.fhir.dk/CarePlan/PersonligHygiejne"
* entry[=].resource = PersonligHygiejne
* entry[+].fullUrl = "https://test.fhir.dk/CarePlan/Dialyse"
* entry[=].resource = Dialyse
* entry[+].fullUrl = "https://test.fhir.dk/Procedure/Saarbehandling"
* entry[=].resource = Saarbehandling    
* entry[+].fullUrl = "https://test.fhir.dk/Encounter/NaesteOpfoelgning"
* entry[=].resource = NaesteOpfoelgning
* entry[+].fullUrl = "https://test.fhir.dk/Observation/VaskeSigFortsaettes"
* entry[=].resource = VaskeSigFortsaettes
* entry[+].fullUrl = "https://test.fhir.dk/Observation/PersonligPlejeFortsaettes"
* entry[=].resource = PersonligPlejeFortsaettes
