This implementation guide describes the delivery of health and eldercare data to FK Gateway. The reporting aims for compliance with the Danish core profiles and the shared information model (FKI) for data in the Danish municipalities.

The profiles for the reporting are restricted to allow only the information that is required to report to the FK Gateway. This is only a subset of the information described in FSIII and FKI.

The error-reporting documentation can be read [here](./FejlrettelseNotatKLGateway.pdf) (in Danish).

## Overview
The data is reported as a collection of instances. A report may contain instances that conform to the profiles defined in this implementation guide. See the figure below.

<img alt="OverviewModel" src="./DeliveryReport.png" style="float:none; display:block; margin-left:auto; margin-right:auto;" />

In addition to being structured as a report, relationships exist between the profiles. These are illustrated in the UML Class Diagram in the figure below.

<img alt="ClassDiagram" src="./ClassDiagramGateway.png" style="float:none; display:block; margin-left:auto; margin-right:auto;" />

The Class diagram shows that all profiles refer to Citizen. Other than that, the documentation is centered around Conditions. The PlannedInterventions and CompletedInterventions can reference the Condition to document why these activities are carried out. A goal (forventet tilstand) always focuses on a certain Condition. A followUpObservation references the Condition that it follows up on.
The GeneralEncounter can be used to report a planned follow-up date for Conditions, which is mandatory. It can also be used to report the delivery of PlannedInterventions.

The content of the DeliveryReport is described in more detail in the following:

## Citizen
Information about the citizen who is the subject of the report. The mandatory information about the citizen is the civil registration number (CPR-nr), identification of the municipality or department holding and reporting the data, and the citizen's deceased status. Information about whether the citizen's journal is active may also be included for error reporting purposes.

### Validation
- Only one citizen resource is present in the report
- The civil registration number is mandatory and is a syntactically valid CPR-nr.
- The managing organization is mandatory and is a syntactically valid SOR code (only code length is currently validated in the profile, but the authorization validates the actual SOR code)
- Deceased status is mandatory, and the citizen is not dead (if the patient is dead, the validation routine throws a warning)
- If the citizen is deceased, all planned interventions in the report must have an end date

## Condition
Information about the conditions (FSIII tilstande) of the citizen as assessed by the care practitioners. A condition represents an assessment of either a home care or a nursing condition, and it must contain the level 2 condition code as defined by FSIII and the time that it was recorded. Home care conditions must also contain the severity of the condition represented as the functioning level as defined by FSIII. A planned follow-up date for the condition is reported via a general encounter referencing the condition.

All information about conditions that has changed since the last reporting must be contained in a new report. Changes in the assessment may include conditions that are new, conditions updated by a new assessment, or conditions that are no longer relevant. A condition that has changed since it was previously reported shall have the same FSIII code.

Free text information about the conditions is not part of this reporting.

Note: A potential problem is not a condition and should not be reported.

### Validation
- A Condition is either a home care or a nursing condition
- Conditions refer to the citizen included in the report
- Conditions have a recording date
- Home care conditions have a valid home care condition code according to FSIII (Funktionsevnetilstand)
- Home care conditions have a valid severity code according to FSIII (Funktionsniveau)
- Nursing conditions have a valid nursing condition code according to FSIII (Helbredstilstand)
- Nursing conditions do not have a severity code

## Goal
Information about the goal (FSIII forventet tilstand) for each home care condition. The goal must contain the condition that the goal addresses, the start date, and the expected severity as defined by FSIII. Only one goal for a home care condition must exist at a given time.

All changes to the goals since the last reporting must be included in a new report. However, changes typically only include entered-in-error. Other changes are considered to be new goals.

Free text information about the goals is not part of this reporting.

### Validation
- Goals refer to the citizen included in the report
- A Goal addresses one home care condition included in the report
- Goals do not address nursing conditions
- Goals have a start date
- The target of a goal is a valid severity code according to FSIII (Funktionsniveau - forventet tilstand)

## Planned Intervention
Information about the planned interventions (FSIII indsatser) that the municipality has granted to address the conditions of the citizen. A planned intervention represents one type of care given to the citizen. It must contain the level 2 code for the intervention, the start time, the end time if ended, and references to the conditions that the intervention addresses if known.

A citizen may have several level 3 interventions for the same level 2 intervention. Level 3 interventions are optional to report. If reported, they contain both the level 2 code and the locally defined level 3 code. Interventions are allowed to be overlapping to support this.

Information about how the intervention is delivered (e.g., individually, in a group, using a robot, or via digital solutions) may also be included.

All changes to the planned interventions since the last reporting must be contained in a new report, including conditions referenced by the reported interventions.

Free text information about planned interventions is not part of this reporting.

### Validation
- Planned interventions refer to the citizen included in the report
- Planned interventions have a start date
- Planned interventions have a valid home care or nursing intervention code according to FSIII (servicelov/sundhedslov/ældrelov indsats)
- Planned interventions refer to zero or more home care or nursing conditions included in the report as reasons for the intervention

## Completed Intervention
Information about completed interventions (FSIII indsatser) that the municipality has delivered as acute or unplanned interventions. A completed intervention represents one type of care given to the citizen. It must contain the level 2 code for the intervention, references to the conditions the intervention addresses if known, and the start time of the delivery. A completed intervention may reference an encounter, but this is optional.

A completed intervention may be documented as a level 3 intervention. Level 3 interventions are reported using both the level 2 code and the locally defined level 3 code.

All changes to the completed but not planned interventions since the last reporting must be contained in a new report, including conditions referenced by the reported interventions.

Free text information about completed interventions is not part of this reporting.

### Validation
- Completed interventions refer to the citizen included in the report
- Completed interventions have a start date
- Completed interventions have a valid home care or nursing intervention code according to FSIII (servicelov/sundhedslov/ældrelov indsats)
- Completed interventions refer to zero or more home care or nursing conditions included in the report as reasons

## General Encounters
General encounters are used to report a planned follow-up date for conditions, which is mandatory. They are also used to report delivered interventions. The encounter references the relevant conditions or planned interventions.

The type of the encounter determines whether the encounter is a follow-up or a delivery of an intervention.

The encounter must contain the expected start date or the actual start time, as well as the delivery mode (e.g., home visit, ambulatory visit, screen visit, or phone).

All referenced encounters from other resources in a report must also be included.

Free text information about encounters is not part of this reporting.

### Validation
- Encounters refer to the citizen included in the report
- Encounters have a start date (opfølgningsdato eller starttidspunkt)
- Encounters have a type that states whether the encounter is a follow-up or a delivery of an intervention
- Encounters have a valid delivery mode (e.g., home visit, ambulatory visit, screen visit, or phone)

## Follow-up Observations
Information about the outcome of a follow-up encounter. Follow-up observations are optional to report and are only used for home care conditions. A follow-up observation must contain the coding for the outcome (FSIII resultat af opfølgning), the time the follow-up was performed, and a reference to one or more home care conditions about which the observation is made.

All changes to the follow-up observations since the last reporting must be included in a new report, including the conditions referenced by the observations.

Free text information about the follow-up outcome is not part of this reporting.

### Validation
- Follow-up observations refer to the citizen included in the report
- Follow-up observations refer to one or more home care conditions included in the report
- Follow-up observations do not refer to nursing conditions
- Follow-up observations have a timestamp for the observation
- Follow-up observations have a valid follow-up code according to FSIII (Resultat af opfølgning)

## DeliveryReport
Reporting is done using the profile KLGatewayCareDeliveryReport, which is a bundle containing multiple resources about one citizen. The source systems must periodically (at least daily) transfer a delivery report containing a snapshot of the current information for each changed citizen with all registrations that have changed since the previous delivery report was transferred. Multiple delivery reports must be delivered if the previous reporting for some reason happened more than one day ago, each covering no more than one day. A full history of changes is not required.

Note that the snapshot of the current information contains information about the whole day, not only the current state for the citizen. For example, an intervention that has ended during the day shall be included in the report with an end date and time along with possible new interventions.

The id of any resource must be universally unique, e.g., a UUID. Resources with the same id as previously reported are considered to be an update of the previously reported information at the time indicated in the metadata of the resource. A resource that has been entered-in-error is invalidated by an update with the same resource id as previously reported.

All resources must contain the metadata defining the profile and lastUpdated information.

### Validation
The delivery report is validated immediately when a source system posts it to the gateway. The gateway validates all the rules defined in this profile for each delivery report and returns the list of errors found in the response. The gateway returns a machine-readable error code if validation errors are found, and a textual description (not machine-readable) of each error which explains the error in terms of the FHIR protocol.

The gateway thus validates that the format of the content is valid, the structure of all resources is correct, the cardinality of all values is valid, codings only contain valid codes, and that all referenced resources are included in the report. The rules described on this page are validated to the extent possible through more complex constraints in the profiles. The constraints in the profiles also contain a textual description to describe the error when the validation finds that a constraint is not observed. This includes more technical validations not listed above, such as fixed values aligned with KL's terminologies (kl-term) and the FHIR standard in general.

The gateway is not able to validate immediately whether the reported data conflicts with previously reported data. Problems like this will probably not be found until the data is processed for business intelligence or reporting to other recipients. Handling these problems will have to be a manual process. The gateway will for obvious reasons not be able to validate whether all the data from the source systems has been reported, including attributes with zero-to-one or zero-to-many cardinality marked as "must support".

## Examples
The implementation guide contains a number of examples for each profile used in a delivery report. See [Delivery report example](Bundle-TestPersonReport.html) for an example of a complete delivery report, or use the more realistic nursing and home care examples in the tabs at the top of the page.

__Note:__ Must support markers are used according to the FHIR specification and mean that the element shall be included in the report if the information is available. A precise definition of what available means in each case is described in the definition of the element.

## Dependencies
{% include dependency-table.xhtml %}

## Cross Version Analysis
{% include cross-version-analysis.xhtml %}

## Global Profiles
{% include globals-table.xhtml %}

## IP Statements
{% include ip-statements.xhtml %}