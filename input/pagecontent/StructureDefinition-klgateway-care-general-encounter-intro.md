### Scope and usage
The Encounter may be instantiated whenever citizens and practitioners meet in a Danish municipality context. `Encounter.subject` is mandatory and must reference the citizen (`KLGatewayCareCitizen`) included in the delivery report.

`Encounter.status` and `Encounter.type` are mandatory.

It is mandatory in FSIII to be able to express follow-up encounters on Conditions. In the planning state, these are documented by setting `Encounter.status` to "planned" and `Encounter.type.coding` to "opfølgning". `Encounter.status` may be changed to "finished" when the follow-up has taken place, but this is optional.

Encounters that are used to deliver an intervention can also be reported. Set `Encounter.type.coding` to "Udførelse af indsats" and `Encounter.status` to "finished".

To report errors, set `Encounter.status` to "entered-in-error".

`Encounter.class` is mandatory in FHIR. In Danish municipalities, the values are used as follows:
* Visits in citizens' homes have the code "HH" (Home health); the code is also used for services that are not strictly health-related, e.g., help with cleaning. This code is also used even if the activities stretch outside the citizen's residence, e.g., a physiotherapist who wants to see a citizen walk outside or a social worker helping with shopping activities.
* Sessions where citizens visit municipality facilities, e.g., for training or health prevention, have the code "AMB" (Ambulatory).
* Encounters delivered as a screen visit should be registered as "Skærmbesøg".
* Encounters delivered using a phone should be registered as "Telefonisk".

The time of the encounter is documented in `Encounter.period.start` and `Encounter.period.end`. `Encounter.period.start` is mandatory. Only planned time is mandatory to report. There is no expectation that the staff update the time if they finish a little earlier or a little later. Populating `Encounter.period.end` is encouraged when reporting on finished encounters.

Encounters can optionally be related to the `KLGatewayCarePlannedIntervention` of which they are a delivery, using `Encounter.extension:basedOnIntervention`. Encounters can also optionally be related to the condition or conditions (`KLGatewayCareCondition`) that are the reason for having the encounter, using `Encounter.reasonReference`; this is used for documenting the condition follow-up encounter.

### Conversions between Danish information model and FHIR-profile

Nedenstående tabel oversætter mellem de attributter, der er defineret i den fælleskommunale informationsmodel (FKI), definerer kort den enkelte attribut på dansk og specificerer, hvilke af FHIR-profilens attributter der skal bruges til specifikation af indholdet.

{:class="grid"}
|   FKI-attribut      | Definition        | FHIR  |
| ------------- |-------------| -----|
|borgerkontaktstatus|Klasse, der indikerer, om kontakten er igangværende, eller om dokumentationen repræsenterer en fremtidig intention eller er historisk.|Encounter.status|
|borgerkontakttype|Klasse, der udtrykker typen af aktivitet, der gennemføres ved kontakten.|Encounter.type.coding|
|borgerkontaktklasse|Klasse, der udtrykker en generel kategori for kontaktens leveringsform.|Encounter.class|
|borgerkontaktstart|Kontaktens start eller planlagte start.|Encounter.period.start|
|borgerkontaktslut|Kontaktens sluttidspunkt eller planlagte sluttidspunkt.|Encounter.period.end|
|borgerkontaktsubjekt|Den borger, som kontakten vedrører.|Encounter.subject|
|borgerkontaktBaseretPå|Den eller de indsatser, der er grunden til, at denne kontakt udføres.|Encounter.extension:basedOnIntervention|
|borgerkontaktTilstand|Den eller de tilstande, der er grunden til, at denne kontakt udføres.|Encounter.reasonReference|