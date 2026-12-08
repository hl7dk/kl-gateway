### Scope and usage
Citizen is used to identify the subject of a delivery report by the personal id number (`Patient.identifier`) and the managing organization (`Patient.managingOrganization`) that acts as the custodian of the reported data. Both `Patient.identifier` and `Patient.managingOrganization` are mandatory. The personal id number must be an official Danish CPR-nummer without hyphen, and the managing organization must be identified by an official SOR code in `Patient.managingOrganization.identifier`.

For most municipalities, the SOR code will be the code for the municipality, but if a municipality delivers services covered by FSIII in different departments using different record systems (thus having multiple custodians), the SOR code of the department that acts as custodian is used.

It is mandatory to report whether the citizen is deceased or not in `Patient.deceasedBoolean`. Reporting data about a deceased citizen (`Patient.deceasedBoolean` set to `true`) triggers a validation warning. Furthermore, if the citizen is deceased, all planned interventions in the delivery report must have an end date (`CarePlan.period.end`) populated.

The optional `Patient.active` attribute indicates whether the citizen's record/journal is active and is used for error reporting purposes. Please look into [FejlrettelseNotatKLGateway.pdf](./FejlrettelseNotatKLGateway.pdf) for further information about error reporting.


### Conversions between Danish information model and FHIR-profile

Nedenstående tabel oversætter mellem de attributter, der er defineret i den fælleskommunale informationsmodel (FKI), definerer kort den enkelte attribut på dansk og specificerer, hvilke af FHIR-profilens attributter der skal bruges til specifikation af indholdet. 

{:class="grid"}
|   FKI-attribut      | Definition        | FHIR  |
| ------------- |-------------| -----|
|borgerCprNummer|Officielt cpr-nummer på borgeren|Patient.identifier.value|
|borgerJournalførendeOrganisation|Organisation som ejer journalen med oplysninger|Patient.managingOrganization.identifier.value|
|borgerErDød|Indikation af om borgeren er død.|Patient.deceasedBoolean|
|borgerHarAktivJournal|Indikation af om borgerens journal er aktiv.|Patient.active|
