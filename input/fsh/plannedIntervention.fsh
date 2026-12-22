Profile: KLGatewayCarePlannedIntervention
Parent: CarePlan
Id: klgateway-care-planned-intervention
Title: "CarePlannedIntervention"
Description: "Planned interventions for nursing and home care in Danish Municipalities."
* identifier ..0
* instantiatesCanonical ..0
* instantiatesUri ..0
* basedOn ..0
* replaces ..0
* partOf ..0
* status ^definition = "Shall be either unknown, entered-in-error, or the status of the intervention at the time of reporting"
* intent = #plan
* category ..0
* title ..0
* description ..0
* subject only Reference(klgateway-care-citizen)
* subject ^type.aggregation = #bundled
* encounter ..0
* period 1..1
* period.start 1..1
* created ..0
* author ..0
* contributor ..0
* careTeam ..0
* addresses ..0
* supportingInfo ..0
* goal ..0
* activity 1..1
* activity.outcomeCodeableConcept ..0
* activity.outcomeReference ..0
* activity.progress ..0
* activity.reference ..0
* activity.detail 1..
* activity.detail.kind ..0
* activity.detail.instantiatesCanonical ..0
* activity.detail.instantiatesUri ..0
* activity.detail.code 1..1
* activity.detail.code.coding ^slicing.discriminator.type = #value
* activity.detail.code.coding ^slicing.discriminator.path = "system"
* activity.detail.code.coding ^slicing.rules = #closed
* activity.detail.code.coding contains level2 1..1 and level3 0..1 MS
* activity.detail.code.coding[level2].system = "urn:oid:1.2.208.176.2.21"
* activity.detail.code.coding[level2] from FSIIICareInterventions
* activity.detail.code.coding[level3].system = "http://fhir.kl.dk/gateway/CodeSystem/LocallyDefinedInterventions"
* activity.detail.code.coding[level3].code 1..1
* activity.detail.code.coding[level3].display 1..1
* activity.detail.code.coding[level3] ^definition = "Shall contain locally defined code if it is a locally defined level 3 intervention"
* activity.detail.reasonCode ..0
* activity.detail.reasonReference only Reference(KLGatewayCareCondition)
* activity.detail.reasonReference MS
* activity.detail.reasonReference ^definition = "Reason for this intervention. Must contain all conditions known to be addressed by this intervention"
* activity.detail.reasonReference ^type.aggregation = #bundled
* activity.detail.goal ..0
* activity.detail.status ^definition = "Shall be either unknown, entered-in-error, or the activity status of the intervention at the time of reporting"
* activity.detail.statusReason ..0
* activity.detail.doNotPerform ..0
* activity.detail.scheduled[x] ..0
* activity.detail.location ..0
* activity.detail.performer ..0
* activity.detail.product[x] ..0
* activity.detail.dailyAmount ..0
* activity.detail.quantity ..0
* activity.detail.description ..0
* note ..0

* activity.detail.extension contains DeliveryType named deliveryType 0..*
* activity.detail.extension[deliveryType].valueCodeableConcept.coding from DeliveryTypes (required)

//Danish descriptions
* activity.detail.code.coding ^short = "[DK] indsatskode"
* period.start ^short = "[DK] indsatsbevillingstid"
* period.end ^short = "[DK] indsatsafslutningstid"
* status ^short = "[DK] indsatsstatus"
* intent ^short = "[DK] indsatshensigt"
* subject ^short = "[DK] indsatssubjekt"
* activity.detail.reasonReference ^short = "[DK] indsatsbegrundelse"
* activity.detail.status ^short = "[DK] indsatsAktivitetsstatus"
* activity.detail.extension[deliveryType] ^short = "[DK] indsatsLeveringstype"


Alias: $FSIII = urn:oid:1.2.208.176.2.21
Alias: $LocalInterventions = http://fhir.kl.dk/gateway/CodeSystem/LocallyDefinedInterventions

Instance: PersonligHygiejne
InstanceOf: KLGatewayCarePlannedIntervention
Description: "Planned intervention doing personal hygiene according to FSIII on the test person"
* status = #active
* intent = #plan
* subject = Reference(TestPerson)
* period.start = 2020-08-14
* activity.detail.code.coding[level2] = $FSIII#17312894-b23f-43d9-9723-b725ac25d872 "Personlig hygiejne"
* activity.detail.code.coding[level3] = $LocalInterventions#H1.1.1 "Speciel personlig pleje"
* activity.detail.status = #in-progress

Instance: Dialyse
InstanceOf: KLGatewayCarePlannedIntervention
Description: "Planned intervention doing dialysis according to FSIII on the test person"
* status = #active
* intent = #plan
* subject = Reference(TestPerson)
* period.start = 2020-08-14
* activity.detail.code.coding[level2] = $FSIII#363f2ea2-6781-497b-969d-71221c676883 "Dialyse"
* activity.detail.status = #in-progress

Instance: TidsafgraensetPlads
InstanceOf: KLGatewayCarePlannedIntervention
Description: "Planned intervention for a time-limited temporary stay (Tidsafgrænset plads under Ældrelovsindsats) according to FSIII on the test person"
* status = #active
* intent = #plan
* subject = Reference(TestPerson)
* period.start = 2026-01-15
* period.end = 2026-01-29
* activity.detail.code.coding[level2] = $FSIII#605724c6-65ed-4da3-9d08-c2b9b53cd5eb "Tidsafgrænset plads"
* activity.detail.status = #in-progress