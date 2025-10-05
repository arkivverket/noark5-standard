Metadatakatalog
===============

Noark 5

Versjon 6.0

Innledning
----------

Ved utarbeidelsen av metadata i Noark 5 er det tatt utgangspunkt i
attributtlistene i Noark 4, ved at attributtene i Noark 4 som utgjør
metadata er identifisert tatt med videre i Noark 5. I tillegg har Dublin
Core gitt noen viktige føringer.

Metadatakatalogen i Noark 5 har også tatt utgangspunkt i tilsvarende
spesifikasjoner (egne vedlegg) i *Moreq2,* samt i *Requirements for
Electronic Records Management* utarbeidet av The National Archives i
England (TNA). Disse to har mye til felles, men det er også en del
forskjeller på hvilke metadata som er tatt med. Metadata i Moreq2 bygger
på *ISO 23081 Records Management Processes - Metadata for Records*, mens
TNA har tatt utgangspunkt i *Dublin Core.*

Navn på metadataelementer
-------------------------

Navnene er obligatoriske ved avlevering og utveksling. Internt i
systemet og i grensesnittet kan helt andre navn brukes. Følgende
prinsipper er brukt når det gjelder navn på metadata:

- Navnene skal settes sammen av vanlige norske begreper, og være så
  selvforklarende som mulig.
- Navnene skal ikke inneholde tall, mellomrom eller andre spesialtegn.
- Navnene skal begynne med liten forbokstav.
- Navnene skrives som en sammenhengende tekststreng, også når de er satt
  sammen av flere ord.
- Dersom navnet er satt sammen av flere ord, skal alle etterfølgende ord
  begynne med stor forbokstav (camelCase), f.eks. *opprettetDato*.
- De særnorske bokstavene æ, ø og å skal ikke brukes i navnene. De
  konverteres etter følgende mønster: æ > ae, ø > oe og å > aa. Grunnen
  til dette er at navn på metadata blir "taggnavn" i XML, og her bør
  ikke disse bokstavene brukes.

Hovedprinsipper for spesifisering av metadataelementer i Noark 5
----------------------------------------------------------------

- Metadataelementene gis en entydig identifikasjon: M etterfulgt av et
  tresifret nummer.
- Metadataene i katalogen grupperes etter innhold, se nedenfor. Hver
  gruppe har sin nummerserie, og det er god plass til å føye til ekstra
  metadata ved senere versjoner.
- I senere versjoner kan eksisterende metadata bli slettet fordi en har
  kommet fram til at de er unødvendige. Dette vil skape "huller" i
  nummerrekkefølgen.
- Metadata blir bare spesifisert én gang, selv om det samme elementet
  vil kunne forekomme i mange forskjellige arkivenheter.
- Det oppgis i hvilke arkivenheter de forskjellige elementene
  forekommer. Dersom det oppgis at et element forekommer i en mappe
  eller registrering, betyr det at de forekommer i alle spesialiseringer
  av mapper og registreringer. Oppgis det at de forekommer i saksmappe
  eller journalpost, trenger de ikke forekomme i mappe eller
  registrering.
- Obligatorisk eller valgfri oppgis for hvert metadataelement. Merk at
  en gruppe metadata godt kan være valgfri, men hvis gruppen forekommer
  kan enkelte av metadataelementene i gruppen være obligatoriske. Mer
  detaljert informasjon om dette finnes i vedlegg 2, "Metadata gruppert
  på objekter". Det samme gjelder antall forekomster.
- Alle arkivenheter skal inneholde en entydig systemidentifikasjon,
  *systemID*.
- Arkivenhetene klasse, mappe og registrering skal også inneholde en
  logisk identifikasjon, f.eks. arkivkode og saksnummer.

Grupper av metadata
-------------------

M001-M019: Identifikasjon

M020-M029: Kjernemetadata (jf. Dublin Core)

M030-M049: Nasjonale identifikatorer

M050-M079: Status

M080-M099: Typer

M100-M199: Datoer

M200-M299: Referanser

M300-M369: Arkiv- og saksbehandlingsfunksjonalitet

M370-M399: Møtebehandling

M400-M449: Korrespondanse

M450-M499: Bevaring og kassasjon

M500-M579: Skjerming og gradering

M580-M599: Brukeradministrasjon og administrativ oppbygning

M600-M659: Logging av hendelser

M660-M679: Logging av arbeidsflyt

M680-M699: Logging av endringer

M700-M799: Tekniske metadata

Avleveringsuttrekk
------------------

De aller fleste metadata nedenfor vil inngå i filen arkivstruktur.xml.
Men det er også definert metadata som bare inngår i filene
*endringslogg.xml, loependeJournal.xml* og *offentligJournal.xml*.

Identifikasjon
--------------

.. list-table::
   :widths: 4 9 6 53

   * - **Nr**
     - **M001**
     - **Navn**
     - **systemID**
   * - **Definisjon**
     - 
     - 
     - Globalt unik identifikasjon av arkivenheten (UID).
   * - **Arkivenhet/objekt**
     - 
     - 
     - *arkiv, arkivdel, klassifikasjonssystem, klasse, mappe,
       registrering, dokumentbeskrivelse, dokumentobjekt*
   * - **Kilde**
     - 
     - 
     - Registreres automatisk av systemet når arkivenheten opprettes
   * - **Arv**
     - 
     - 
     - Nei
   * - **Betingelser**
     - 
     - 
     - Skal ikke kunne endres
   * - **Kommentarer**
     - 
     - 
     - Alle referanser fra en arkivenhet til en annen skal peke til
       arkivenhetens systemidentifikasjon. Dette gjelder også referanser
       fra en arkivdel til en annen, f.eks. mellom to arkivperioder som
       avleveres på forskjellig tidspunkt. Samme arkivenhet skal ha
       samme systemID uavhengig av hvor den finnes, og på tvers av
       filene i arkivuttrekket, slik at det er mulig å spore hendelser
       knyttet til arkivenheten, og gjenfinne samme arkivenhet i de
       ulike filene i arkivuttrekket.

.. list-table::
   :widths: 4 9 6 53

   * - **Nr**
     - **M002**
     - **Navn**
     - **klasseID**
   * - **Definisjon**
     - 
     - 
     - Entydig identifikasjon av klassen innenfor
       klassifikasjonssystemet.
   * - **Arkivenhet/objekt**
     - 
     - 
     - *klasse*
   * - **Kilde**
     - 
     - 
     - Alle klasser i et klassifikasjonssystem opprettes vanligvis når
       et arkivsystem tas i bruk. Men enkelte løsninger kan tillate at
       det opprettes nye klasser ved behov (mest aktuelt ved
       objektbasert klassifikasjon).
   * - **Arv**
     - 
     - 
     - Nei
   * - **Betingelser**
     - 
     - 
     - Skal ikke kunne endres
   * - **Kommentarer**
     - 
     - 
     - Ulike klassifikasjonssystemer innenfor samme informasjonssystem
       kan inneholde en eller flere av de samme identifikasjonene.
       Identifikasjonen kan være rent numerisk, men kan også være
       alfanumerisk og ha et logisk meningsinnhold.

.. list-table::
   :widths: 4 9 6 53

   * - **Nr**
     - **M003**
     - **Navn**
     - **mappeID**
   * - **Definisjon**
     - 
     - 
     - Entydig identifikasjon av mappen innenfor det arkivet mappen
       tilhører.
   * - **Arkivenhet**
     - 
     - 
     - *mappe*
   * - **Kilde**
     - 
     - 
     - Registreres automatisk av systemet etter interne regler
   * - **Arv**
     - 
     - 
     - Ja, til registrering, og aggregeres i *M004* *registreringsID* i
       kombinasjon med *M015 journalpostnummer*
   * - **Betingelser**
     - 
     - 
     - Skal ikke kunne endres
   * - **Kommentarer**
     - 
     - 
     - Ulike arkiver innenfor samme arkivsystem, kan inneholde en eller
       flere av de samme identifikasjonene. En mappeidentifikasjon kan
       være rent numerisk, men kan også ha en logisk oppbygning.

       Kombinasjonen saksår og sakssekvensnummer er en vanlig måte å
       bygge opp saksidentifikasjon på, da kan mappeID bestå av en
       sammenslåing av de to metadataelementene M011 saksaar og M012
       sakssekvensnummer.

.. list-table::
   :widths: 4 9 6 53

   * - **Nr**
     - **M004**
     - **Navn**
     - **registreringsID**
   * - **Definisjon**
     - 
     - 
     - Entydig identifikasjon av registreringen innenfor arkivet.
   * - **Arkivenhet**
     - 
     - 
     - *Registrering*
   * - **Kilde**
     - 
     - 
     - Registreres automatisk av systemet etter interne regler
   * - **Arv**
     - 
     - 
     - Kan arve *M003 mappeID* fra mappe og kombinere det med *M015
       journalpostnummer*
   * - **Betingelser**
     - 
     - 
     - Skal normalt ikke kunne endres. Ved flytting til en annen mappe,
       kan endring av *registreringsID* forekomme.
   * - **Kommentarer**
     - 
     - 
     - Ulike arkiv innenfor samme system kan inneholde samme
       identifikasjon. Identifikasjonen kan være rent numerisk, men den
       kan også ha en logisk oppbygging.

       Kombinasjonen saksår, sakssekvensnummer og dokumentnummer i sak
       er en vanlig måte å bygge opp en dokumentidentifikasjon innenfor
       et sakarkiv på. Da kan registreringsID bestå av de tre
       metadataelementene M011 saksaar, M012 sakssekvensnummer og M007
       dokumentnummer.

.. list-table::
   :widths: 4 9 6 53

   * - **Nr**
     - **M005**
     - **Navn**
     - **versjonsnummer**
   * - **Definisjon**
     - 
     - 
     - Identifikasjon av versjoner innenfor ett og samme dokument.
   * - **Arkivenhet**
     - 
     - 
     - *dokumentobjekt*
   * - **Kilde**
     - 
     - 
     - Registreres automatisk når en ny versjon arkiveres
   * - **Arv**
     - 
     - 
     - Nei
   * - **Betingelser**
     - 
     - 
     - Skal ikke endres. Den eldste versjonen skal ha det laveste
       nummeret. Dersom arkiverte versjoner er slettet (gjelder ikke
       siste versjon), vil dette skape "huller" i nummerrekkefølgen.
   * - **Kommentarer**
     - 
     - 
     - Versjonsnummer gjelder bare arkiverte versjoner.

.. list-table::
   :widths: 4 9 6 53

   * - **Nr**
     - **M006**
     - **Navn**
     - **arkivskaperID**
   * - **Definisjon**
     - 
     - 
     - Unik ID for arkivskaperen
   * - **Arkivenhet**
     - 
     - 
     - *arkiv*
   * - **Kilde**
     - 
     - 
     - Registreres manuelt ved opprettelsen av arkivet
   * - **Arv**
     - 
     - 
     - Nei
   * - **Betingelser**
     - 
     - 
     - 
   * - **Kommentarer**
     - 
     - 
     - Kan være organisasjonsnummer (Brønnøysundregistrene) eller annen
       identifikasjon avtalt med arkivdepotet

.. list-table::
   :widths: 4 9 6 53

   * - **Nr**
     - **M007**
     - **Navn**
     - **dokumentnummer**
   * - **Definisjon**
     - 
     - 
     - Identifikasjon av dokumentene innenfor en registrering
   * - **Arkivenhet**
     - 
     - 
     - *dokumentbeskrivelse*
   * - **Kilde**
     - 
     - 
     - Registreres automatisk av systemet
   * - **Arv**
     - 
     - 
     - Nei
   * - **Betingelser**
     - 
     - 
     - Skal bare kunne endres etter spesielle regler hvis registreringen
       endrer tilknytning til mappe.
   * - **Kommentarer**
     - 
     - 
     - Dokumentnummeret avgjør i hvilken rekkefølge dokumentene vises i
       brukergrensesnittet. Normalt skal hoveddokument vises før
       vedleggene.

.. list-table::
   :widths: 4 9 6 53

   * - **Nr**
     - **M008**
     - **Navn**
     - **moetenummer**
   * - **Definisjon**
     - 
     - 
     - Identifikasjon av møter som et utvalg har avholdt, viser
       rekkefølgene på møtene
   * - **Arkivenhet**
     - 
     - 
     - *moetemappe*
   * - **Kilde**
     - 
     - 
     - Registreres automatisk av systemet, eventuelt også manuelt
   * - **Arv**
     - 
     - 
     - Nei
   * - **Betingelser**
     - 
     - 
     - 
   * - **Kommentarer**
     - 
     - 
     - 

.. list-table::
   :widths: 4 9 6 53

   * - **Nr**
     - **M010**
     - **Navn**
     - **partID**
   * - **Definisjon**
     - 
     - 
     - Unik ID for en part
   * - **Arkivenhet**
     - 
     - 
     - *part*
   * - **Kilde**
     - 
     - 
     - Registreres manuelt når part opprettes
   * - **Arv**
     - 
     - 
     - Nei
   * - **Betingelser**
     - 
     - 
     - 
   * - **Kommentarer**
     - 
     - 
     - Kan være fødselsnummer eller annen personidentifikasjon,
       alternativt foretaksnummer eller tilsvarende for virksomheter.

.. list-table::
   :widths: 4 9 6 53

   * - **Nr**
     - **M011**
     - **Navn**
     - **saksaar**
   * - **Definisjon**
     - 
     - 
     - Inngår i M\ *003 mappeID*. Viser året saksmappen ble opprettet i
       Noark-systemet.
   * - **Arkivenhet**
     - 
     - 
     - *saksmappe*
   * - **Kilde**
     - 
     - 
     - Registreres automatisk når saksmappen opprettes
   * - **Arv**
     - 
     - 
     - Kopieres fra M\ *003 mappeID*
   * - **Betingelser**
     - 
     - 
     - Skal ikke kunne endres
   * - **Kommentarer**
     - 
     - 
     - Se kommentar under *M012 sakssekvensnummer*

.. list-table::
   :widths: 4 9 6 53

   * - **Nr**
     - **M012**
     - **Navn**
     - **sakssekvensnummer**
   * - **Definisjon**
     - 
     - 
     - Inngår i M\ *003 mappeID*. Viser rekkefølgen når saksmappen ble
       opprettet innenfor året.
   * - **Arkivenhet**
     - 
     - 
     - *saksmappe*
   * - **Kilde**
     - 
     - 
     - Registreres automatisk når saksmappen opprettes
   * - **Arv**
     - 
     - 
     - Kopieres fra M\ *003 mappeID*
   * - **Betingelser**
     - 
     - 
     - Skal ikke kunne endres
   * - **Kommentarer**
     - 
     - 
     - Kombinasjonen saksår og sakssekvensnummer er ikke obligatorisk,
       men anbefales brukt i sakarkiver.

.. list-table::
   :widths: 4 9 6 53

   * - **Nr**
     - **M013**
     - **Navn**
     - **journalaar**
   * - **Definisjon**
     - 
     - 
     - Viser året journalposten ble opprettet
   * - **Arkivenhet**
     - 
     - 
     - *journalpost*
   * - **Kilde**
     - 
     - 
     - Registreres automatisk når journalposten opprettes
   * - **Arv**
     - 
     - 
     - 
   * - **Betingelser**
     - 
     - 
     - Skal ikke kunne endres
   * - **Kommentarer**
     - 
     - 
     - Kombineres med *M014 journalsekvensnummer*, se kommentar under
       denne

.. list-table::
   :widths: 4 9 6 53

   * - **Nr**
     - **M014**
     - **Navn**
     - **journalsekvensnummer**
   * - **Definisjon**
     - 
     - 
     - Viser rekkefølgen når journalposten ble opprettet under året
   * - **Arkivenhet**
     - 
     - 
     - *journalpost*
   * - **Kilde**
     - 
     - 
     - Registreres automatisk når journalposten opprettes
   * - **Arv**
     - 
     - 
     - 
   * - **Betingelser**
     - 
     - 
     - Skal ikke kunne endres
   * - **Kommentarer**
     - 
     - 
     - Kombineres med *M013 journalaar.*

       Kombinasjonen journalår og sekvensnummer er ikke obligatorisk,
       men anbefales brukt i sakarkiver. Noen rapporter er sortert på
       denne kombinasjonen, f.eks. løpende- og offentlig journal. Dersom
       journalår og sekvensnummer ikke brukes, må kronologiske
       utskrifter sorteres etter andre kriterier (f.eks. journalpostens
       *opprettetDato*).

.. list-table::
   :widths: 4 9 6 53

   * - **Nr**
     - **M015**
     - **Navn**
     - **journalpostnummer**
   * - **Definisjon**
     - 
     - 
     - Viser rekkefølgen på journalpostene innenfor saksmappen,.
   * - **Arkivenhet**
     - 
     - 
     - *journalpost*
   * - **Kilde**
     - 
     - 
     - Registreres automatisk når journalposten opprettes
   * - **Arv**
     - 
     - 
     - 
   * - **Betingelser**
     - 
     - 
     - Skal normalt ikke endres, men ved flytting til en annen saksmappe
       kan journalposten få et nytt nummer (fordi det inngår i en annen
       nummerrekkefølge i denne mappen).
   * - **Kommentarer**
     - 
     - 
     - Er ikke obligatorisk, men anbefales brukt i sakarkiver.
       Kombineres med *M003 mappeID*, og inngår i *M004
       registreringsID*. Dersom journalpostnummer ikke brukes, må andre
       kriterier kunne identifisere journalpostenes rekkefølge innenfor
       saksmappen.

Kjernemetadata (jf. Dublin Core)
--------------------------------

.. list-table::
   :widths: 4 9 6 53

   * - **Nr**
     - **M020**
     - **Navn**
     - **tittel**
   * - **Definisjon**
     - 
     - 
     - Tittel eller navn på arkivenheten
   * - **Arkivenhet**
     - 
     - 
     - *arkiv, arkivdel, klassifikasjonssystem, klasse, mappe,
       registrering, dokumentbeskrivelse* (ikke dokumentobjekt),
       forekommer også i *presedens*
   * - **Kilde**
     - 
     - 
     - Kan registreres manuelt eller hentes automatisk fra relevante
       kilder.
   * - **Arv**
     - 
     - 
     - 
   * - **Betingelser**
     - 
     - 
     - Skal normalt ikke kunne endres etter at enheten er lukket, eller
       dokumentene arkivert
   * - **Kommentarer**
     - 
     - 
     - 

.. list-table::
   :widths: 4 9 6 53

   * - **Nr**
     - **M021**
     - **Navn**
     - **beskrivelse**
   * - **Definisjon**
     - 
     - 
     - Tekstlig beskrivelse av arkivenheten
   * - **Arkivenhet**
     - 
     - 
     - *arkiv, arkivdel, klassifikasjonssystem, klasse, mappe,
       registrering, dokumentbeskrivelse* (ikke dokumentobjekt),
       forekommer også i *arkivskaper* og *presedens*
   * - **Kilde**
     - 
     - 
     - Registreres manuelt
   * - **Arv**
     - 
     - 
     - Nei
   * - **Betingelser**
     - 
     - 
     - 
   * - **Kommentarer**
     - 
     - 
     - 
   * - **Nr**
     - **M022**
     - **Navn**
     - **noekkelord**
   * - **Definisjon**
     - 
     - 
     - Nøkkelord eller stikkord som beskriver innholdet i enheten
   * - **Arkivenhet**
     - 
     - 
     - *klasse*, *mappe*, *registrering*
   * - **Kilde**
     - 
     - 
     - Registreres vanligvis ved oppslag fra liste (f.eks. en tesaurus).
       Kan også registreres automatisk på grunnlag av dokumentinnhold
       eller integrering med fagsystem.
   * - **Arv**
     - 
     - 
     - Nei
   * - **Betingelser**
     - 
     - 
     - 
   * - **Kommentarer**
     - 
     - 
     - Nøkkelord kan brukes for å forbedre mulighetene for søking og
       gjenfinning. Nøkkelord skal ikke erstatte klassifikasjon.

.. list-table::
   :widths: 4 9 6 53

   * - **Nr**
     - **M023**
     - **Navn**
     - **arkivskaperNavn**
   * - **Definisjon**
     - 
     - 
     - Navn på organisasjonen som har skapt arkivet
   * - **Arkivenhet**
     - 
     - 
     - *arkiv*
   * - **Kilde**
     - 
     - 
     - Registreres manuelt ved opprettelsen av arkivet.
   * - **Arv**
     - 
     - 
     - Nei
   * - **Betingelser**
     - 
     - 
     - 
   * - **Kommentarer**
     - 
     - 
     - 

.. list-table::
   :widths: 4 9 6 53

   * - **Nr**
     - **M024**
     - **Navn**
     - **forfatter**
   * - **Definisjon**
     - 
     - 
     - Navn på person (eller eventuelt organisasjon) som har forfattet
       eller skapt dokumentet.
   * - **Arkivenhet**
     - 
     - 
     - *registrering*, *dokumentbeskrivelse*
   * - **Kilde**
     - 
     - 
     - Registreres automatisk av systemet, automatisk fra innholdet i
       dokumentet eller manuelt
   * - **Arv**
     - 
     - 
     - Nei
   * - **Betingelser**
     - 
     - 
     - 
   * - **Kommentarer**
     - 
     - 
     - Sakarkiver har tradisjonelt ikke noen forfatter på journalposten,
       men kan eventuelt ha det på dokumentbeskrivelsen. I en
       journalpost vil derfor forfatter vanligvis være forstått som
       *M307 saksbehandler* (utgående og organinterne dokumenter) eller
       eventuelt *M400 korrespondansepartNavn* (ved inngående
       dokumenter). Fagsystemer uten korrespondansedokumenter bør normal
       ha en forfatter. Her kan personnavn eventuelt erstattes med en
       kilde (f.eks. et system).
   * - **Nr**
     - **M025**
     - **Navn**
     - **offentligTittel**
   * - **Definisjon**
     - 
     - 
     - Offentlig tittel på arkivenheten, ord som skal skjermes er
       fjernet fra innholdet i tittelen (erstattet med \*****\*)
   * - **Arkivenhet**
     - 
     - 
     - *mappe*, *registrering*
   * - **Kilde**
     - 
     - 
     - 
   * - **Arv**
     - 
     - 
     - 
   * - **Betingelser**
     - 
     - 
     - Obligatorisk i arkivuttrekk dersom tittelen inneholder ord som
       skal skjermes, jf. *M502 skjermingMetadata.*
   * - **Kommentarer**
     - 
     - 
     - I løpende og offentlig journaler skal offentligTittel være med
       dersom ord i tittelfeltet skal skjermes.

Nasjonale identifikatorer 
--------------------------

.. list-table::
   :widths: 4 9 6 53

   * - **Nr**
     - **M030**
     - **Navn**
     - **kommunenummer**
   * - **Definisjon**
     - 
     - 
     - Firesifret kode som entydig identifiserer en kommune
   * - **Arkivenhet/objekt**
     - 
     - 
     - *matrikkelnummer, planident*
   * - **Kilde**
     - 
     - 
     - 
   * - **Arv**
     - 
     - 
     - Nei
   * - **Betingelser**
     - 
     - 
     - 
   * - **Kommentarer**
     - 
     - 
     - De to første sifrene identifiserer fylke og de to siste
       identifiserer kommunen innefor fylket. Tildeles av SSB.

.. list-table::
   :widths: 4 9 6 53

   * - **Nr**
     - **M031**
     - **Navn**
     - **gaardsnummer**
   * - **Definisjon**
     - 
     - 
     - Nummerering av gårdsenhet i matrikkelen, nummeret er unikt
       innenfor kommunen
   * - **Arkivenhet/objekt**
     - 
     - 
     - *matrikkelnummer*
   * - **Kilde**
     - 
     - 
     - 
   * - **Arv**
     - 
     - 
     - Nei
   * - **Betingelser**
     - 
     - 
     - 
   * - **Kommentarer**
     - 
     - 
     - SOSI-format-navn/datatype/lengde: GNR/H/5

.. list-table::
   :widths: 4 9 6 53

   * - **Nr**
     - **M032**
     - **Navn**
     - **bruksnummer**
   * - **Definisjon**
     - 
     - 
     - Fortløpende nummerering av bruk under gårdsnummer
   * - **Arkivenhet/objekt**
     - 
     - 
     - *matrikkelnummer*
   * - **Kilde**
     - 
     - 
     - 
   * - **Arv**
     - 
     - 
     - Nei
   * - **Betingelser**
     - 
     - 
     - 
   * - **Kommentarer**
     - 
     - 
     - SOSI-format-navn/datatype/lengde: BNR/H/4

.. list-table::
   :widths: 4 9 6 53

   * - **Nr**
     - **M033**
     - **Navn**
     - **festenummer**
   * - **Definisjon**
     - 
     - 
     - Fortløpende nummerering av fester under gårdsnummer/bruksnummer
   * - **Arkivenhet/objekt**
     - 
     - 
     - *matrikkelnummer*
   * - **Kilde**
     - 
     - 
     - 
   * - **Arv**
     - 
     - 
     - Nei
   * - **Betingelser**
     - 
     - 
     - 
   * - **Kommentarer**
     - 
     - 
     - Underoppdeling under bruksnummer, angir enheter som kan omsettes
       og pantsettes. Del av matrikkelnummeret som identifiserer
       festegrunn (tomt). Tas i bruk når et bruksnummer skal deles opp i
       flere grunneiendommer. SOSI-format-navn/datatype/lengde: FNR/H/4

.. list-table::
   :widths: 4 9 6 53

   * - **Nr**
     - **M034**
     - **Navn**
     - **seksjonsnummer**
   * - **Definisjon**
     - 
     - 
     - Fortløpende nummerering av seksjoner under
       gårdsnummer/bruksnummer og eventuelt festenummer
   * - **Arkivenhet/objekt**
     - 
     - 
     - *matrikkelnummer*
   * - **Kilde**
     - 
     - 
     - 
   * - **Arv**
     - 
     - 
     - Nei
   * - **Betingelser**
     - 
     - 
     - 
   * - **Kommentarer**
     - 
     - 
     - Underoppdeling under bruksnummer, angir enheter som kan omsettes
       og selges. Typisk i leilighetsbygg i flere etasjer,
       forretningsgårder eller en blanding av forretninger og
       leiligheter. SOSI-format-navn/datatype/lengde: SNR/H/3.

.. list-table::
   :widths: 4 9 6 53

   * - **Nr**
     - **M035**
     - **Navn**
     - **bygningsnummer**
   * - **Definisjon**
     - 
     - 
     - Entydig identifikasjon av bygning i matrikkelen
   * - **Arkivenhet/objekt**
     - 
     - 
     - *Byggident*
   * - **Kilde**
     - 
     - 
     - 
   * - **Arv**
     - 
     - 
     - Nei
   * - **Betingelser**
     - 
     - 
     - 
   * - **Kommentarer**
     - 
     - 
     - Bygningsnumrene er unike på landsbasis, og tildeles automatisk.
       SOSI-format-navn/datatype/lengde: BYGGNR/H/9

.. list-table::
   :widths: 4 9 6 53

   * - **Nr**
     - **M036**
     - **Navn**
     - **endringsloepenummer**
   * - **Definisjon**
     - 
     - 
     - Entydig identifikasjon av endring av bygning i matrikkelen
   * - **Arkivenhet/objekt**
     - 
     - 
     - *byggident*
   * - **Kilde**
     - 
     - 
     - 
   * - **Arv**
     - 
     - 
     - Nei
   * - **Betingelser**
     - 
     - 
     - 
   * - **Kommentarer**
     - 
     - 
     - Løpende nummerering av bygningsendringer til en bygning.
       SOSI-format-navn/datatype/lengde: BYGN_ENDR_LØPENR/H/2 Denne kan
       utelates når det kun er bygningen som skal identifiseres.

.. list-table::
   :widths: 4 9 6 53

   * - **Nr**
     - **M037**
     - **Navn**
     - **fylkesnummer**
   * - **Definisjon**
     - 
     - 
     - Tosifret kode som entydig identifiserer et fylke
   * - **Arkivenhet/objekt**
     - 
     - 
     - *planident*
   * - **Kilde**
     - 
     - 
     - 
   * - **Arv**
     - 
     - 
     - Nei
   * - **Betingelser**
     - 
     - 
     - 
   * - **Kommentarer**
     - 
     - 
     - Fylkesnummer blir fastsatt av Kommunal- og
       moderniseringsdepartementet, og brukes i offentlige registre og
       statistikk.

.. list-table::
   :widths: 4 9 6 53

   * - **Nr**
     - **M038**
     - **Navn**
     - **landkode**
   * - **Definisjon**
     - 
     - 
     - Entydig identifikasjon av et land
   * - **Arkivenhet/objekt**
     - 
     - 
     - *part, korrespondansepart, planident*
   * - **Kilde**
     - 
     - 
     - 
   * - **Arv**
     - 
     - 
     - Nei
   * - **Betingelser**
     - 
     - 
     - 
   * - **Kommentarer**
     - 
     - 
     - To-bokstavs kode i hht. ISO 3166

.. list-table::
   :widths: 4 9 6 53

   * - **Nr**
     - **M039**
     - **Navn**
     - **planidentifikasjon**
   * - **Definisjon**
     - 
     - 
     - Entydig identifikasjon for en plan innen en kommune eller et
       fylke
   * - **Arkivenhet/objekt**
     - 
     - 
     - *planident*
   * - **Kilde**
     - 
     - 
     - 
   * - **Arv**
     - 
     - 
     - Nei
   * - **Betingelser**
     - 
     - 
     - 
   * - **Kommentarer**
     - 
     - 
     - Jamfør krav i plan- og bygningsloven, mv. om at kommuner og
       fylkeskommuner skal utarbeide planer.

.. list-table::
   :widths: 4 9 6 53

   * - **Nr**
     - **M040**
     - **Navn**
     - **x**
   * - **Definisjon**
     - 
     - 
     - Østlig koordinat for et geografisk punkt
   * - **Arkivenhet/objekt**
     - 
     - 
     - *posisjon*
   * - **Kilde**
     - 
     - 
     - 
   * - **Arv**
     - 
     - 
     - Nei
   * - **Betingelser**
     - 
     - 
     - 
   * - **Kommentarer**
     - 
     - 
     - Østlig UTM-koordinat for et punkt, definisjonen er avhengig av
       valgt koordinatsystem.

.. list-table::
   :widths: 4 9 6 53

   * - **Nr**
     - **M041**
     - **Navn**
     - **y**
   * - **Definisjon**
     - 
     - 
     - Nordlig koordinat for et geografisk punkt
   * - **Arkivenhet/objekt**
     - 
     - 
     - *posisjon*
   * - **Kilde**
     - 
     - 
     - 
   * - **Arv**
     - 
     - 
     - Nei
   * - **Betingelser**
     - 
     - 
     - 
   * - **Kommentarer**
     - 
     - 
     - Nordlig UTM-koordinat for et punkt, definisjonen er avhengig av
       valgt koordinatsystem.

.. list-table::
   :widths: 4 9 6 53

   * - **Nr**
     - **M042**
     - **Navn**
     - **z**
   * - **Definisjon**
     - 
     - 
     - Høyden til et geografisk punkt
   * - **Arkivenhet/objekt**
     - 
     - 
     - *posisjon*
   * - **Kilde**
     - 
     - 
     - 
   * - **Arv**
     - 
     - 
     - Nei
   * - **Betingelser**
     - 
     - 
     - 
   * - **Kommentarer**
     - 
     - 
     - Høyde avhenger av koordinatsystemet (f.eks. høyde over havet
       eller høyde vs. overflaten).

.. list-table::
   :widths: 4 9 6 53

   * - **Nr**
     - **M043**
     - **Navn**
     - **referansekoordinatsystem**
   * - **Definisjon**
     - 
     - 
     - Geografiske koordinaters referansesystem
   * - **Arkivenhet/objekt**
     - 
     - 
     - *posisjon*
   * - **Kilde**
     - 
     - 
     - 
   * - **Arv**
     - 
     - 
     - Nei
   * - **Betingelser**
     - 
     - 
     - 
   * - **Kommentarer**
     - 
     - 
     - Ved bruk av geografiske koordinater skal det oppgis en
       identifikator som viser hvilket referansekoordinatsystem
       koordinatene tilhører. Denne identifikatoren skal normalt være i
       formatet EPSG:{nummer}, der {nummer} er en EPSG-kode som entydig
       definerer systemet.

       Eksempler på vanlige EPSG-koder:

       - EPSG:32632 = Sør-Norge

       - EPSG:32633 = Hele Norge / Nord-Norge

       - EPSG:32635 = Finnmark

       Dersom koordinatsystemet som er brukt ikke har en tilhørende
       EPSG-kode, kan det defineres en egendefinert verdi i
       metadatafeltet som ikke starter med EPSG. Egendefinert verdi skal
       avklares med Arkivverket før den tas i bruk. (PS: må den avklares
       med oss? Så lenge referansekoordinatsystemet er godt beskrevet?)

       Offisielle EPSG-koder finnes blant annet i katalogen til
       GeoNorge: https://register.geonorge.no/epsg-koder

.. list-table::
   :widths: 4 9 6 53

   * - **Nr**
     - **M048**
     - **Navn**
     - **personID**
   * - **Definisjon**
     - 
     - 
     - Entydig identifikasjon av en person
   * - **Arkivenhet/objekt**
     - 
     - 
     - *part, korrespondansepart*
   * - **Kilde**
     - 
     - 
     - 
   * - **Arv**
     - 
     - 
     - Nei
   * - **Betingelser**
     - 
     - 
     - 
   * - **Kommentarer**
     - 
     - 
     - For norske personer eller utenlandske personer med midlertidig
       opphold i Norge, fødselsnummer eller d-nummer fra
       Folkeregisteret. For utenlandske personer, to-bokstavers landkode
       i hht. ISO 3166 etterfulgt av skråstrek etterfulgt av nasjonal
       person-identifikator.

.. list-table::
   :widths: 4 9 6 53

   * - **Nr**
     - **M049**
     - **Navn**
     - **organisasjonsID**
   * - **Definisjon**
     - 
     - 
     - Entydig identifikasjon av en organisasjon
   * - **Arkivenhet/objekt**
     - 
     - 
     - *part, korrespondansepart*
   * - **Kilde**
     - 
     - 
     - 
   * - **Arv**
     - 
     - 
     - Nei
   * - **Betingelser**
     - 
     - 
     - 
   * - **Kommentarer**
     - 
     - 
     - For norske organisasjoner, organisasjonsnummer fra
       Enhetsregisteret. For utenlandske organisasjoner, firesifret
       landkode i hht. ISO 6523 etterfulgt av kolon etterfulgt av
       nasjonal organisasjons-identifikator.

Status
------

.. list-table::
   :widths: 4 9 6 53

   * - **Nr**
     - **M050**
     - **Navn**
     - **arkivstatus**
   * - **Definisjon**
     - 
     - 
     - Status til arkivet
   * - **Arkivenhet**
     - 
     - 
     - *arkiv*
   * - **Kilde**
     - 
     - 
     - Registreres når arkivet opprettes eller ved skifte av status.
   * - **Arv**
     - 
     - 
     - Nei
   * - **Betingelser**
     - 
     - 
     - Obligatoriske verdier:

       - "Opprettet"

       - "Avsluttet"

       Skifte av status kan bare utføres av autoriserte personer.
   * - **Kommentarer**
     - 
     - 
     - 

.. list-table::
   :widths: 4 9 6 53

   * - **Nr**
     - **M051**
     - **Navn**
     - **arkivdelstatus**
   * - **Definisjon**
     - 
     - 
     - Status til den arkivperioden som arkivdelen omfatter
   * - **Arkivenhet**
     - 
     - 
     - *arkivdel*
   * - **Kilde**
     - 
     - 
     - Registreres manuelt når arkivdelen opprettes eller ved skifte av
       status.
   * - **Arv**
     - 
     - 
     - Nei
   * - **Betingelser**
     - 
     - 
     - Obligatoriske verdier:

       - "Aktiv periode"

       - "Overlappingsperiode"

       - "Avsluttet periode"

       Skifte av status kan bare utføres av autoriserte personer.
   * - **Kommentarer**
     - 
     - 
     - Arkivdeler som avleveres skal ha status "Avsluttet periode"

.. list-table::
   :widths: 4 9 6 53

   * - **Nr**
     - **M052**
     - **Navn**
     - **saksstatus**
   * - **Definisjon**
     - 
     - 
     - Status til saksmappen, dvs. hvor langt saksbehandlingen har
       kommet.
   * - **Arkivenhet**
     - 
     - 
     - *saksmappe*
   * - **Kilde**
     - 
     - 
     - Registreres automatisk gjennom forskjellig
       saksbehandlings­funksjonalitet, eller overstyres manuelt.
   * - **Arv**
     - 
     - 
     - Nei
   * - **Betingelser**
     - 
     - 
     - Obligatoriske verdier:

       - "Under behandling"

       - "Avsluttet"

       - "Utgår"

       Arkivskaper bør i tillegg kunne definere og opprette egne
       statusverdier, som må beskrives/forklares ved uttrekk.
   * - **Kommentarer**
     - 
     - 
     - 

.. list-table::
   :widths: 4 9 6 53

   * - **Nr**
     - **M053**
     - **Navn**
     - **journalstatus**
   * - **Definisjon**
     - 
     - 
     - Status til journalposten, dvs. om dokumentet er registrert, under
       behandling eller endelig arkivert.
   * - **Arkivenhet**
     - 
     - 
     - *journalpost*
   * - **Kilde**
     - 
     - 
     - Registreres automatisk gjennom forskjellig
       saksbehandlings­funksjonalitet, eller overstyres manuelt.
   * - **Arv**
     - 
     - 
     - Nei
   * - **Betingelser**
     - 
     - 
     - Obligatoriske verdier:

       - "Journalført"

       - "Ekspedert"

       - "Arkivert"

       - "Utgår"

       Arkivskaper bør i tillegg kunne definere og opprette egne
       statusverdier, som må beskrives/forklares ved uttrekk.
   * - **Kommentarer**
     - 
     - 
     - Journalposter som avleveres skal ha en status. Statuser på
       journalposter skal være autentiske fra danningen, og ikke endres
       i forbindelse med uttrekk.

.. list-table::
   :widths: 4 9 6 53

   * - **Nr**
     - **M054**
     - **Navn**
     - **dokumentstatus**
   * - **Definisjon**
     - 
     - 
     - Status til dokumentet
   * - **Arkivenhet**
     - 
     - 
     - *dokumentbeskrivelse*
   * - **Kilde**
     - 
     - 
     - Kan endres automatisk ved endring i saksstatus eller
       journalstatus.
   * - **Arv**
     - 
     - 
     - Nei
   * - **Betingelser**
     - 
     - 
     - Obligatoriske verdier:

       - "Dokumentet er under redigering"

       - "Dokumentet er ferdigstilt"
   * - **Kommentarer**
     - 
     - 
     - Dokumentbeskrivelser som avlevers skal ha status "Dokumentet er
       ferdigstilt".

.. list-table::
   :widths: 4 9 6 53

   * - **Nr**
     - **M055**
     - **Navn**
     - **moeteregistreringsstatus**
   * - **Definisjon**
     - 
     - 
     - Status til møteregistreringen
   * - **Arkivenhet**
     - 
     - 
     - *moeteregistrering*
   * - **Kilde**
     - 
     - 
     - 
   * - **Arv**
     - 
     - 
     - Nei
   * - **Betingelser**
     - 
     - 
     - Valgfrie verdier, eksempler:

       - "Ferdig behandlet av utvalget"

       - "Utsatt til nytt møte i samme utvalg"

       - "Sendt tilbake til foregående utvalg"
   * - **Kommentarer**
     - 
     - 
     - 

.. list-table::
   :widths: 4 9 6 53

   * - **Nr**
     - **M056**
     - **Navn**
     - **presedensstatus**
   * - **Definisjon**
     - 
     - 
     - Informasjon om presedensen er gjeldende eller foreldet
   * - **Arkivenhet**
     - 
     - 
     - *saksmappe* eller *journalpost*
   * - **Kilde**
     - 
     - 
     - 
   * - **Arv**
     - 
     - 
     - Nei
   * - **Betingelser**
     - 
     - 
     - Obligatoriske verdier:

       - "Gjeldende"

       - "Foreldet"
   * - **Kommentarer**
     - 
     - 
     - 

Typer
-----

.. list-table::
   :widths: 4 9 6 53

   * - **Nr**
     - **M082**
     - **Navn**
     - **journalposttype**
   * - **Definisjon**
     - 
     - 
     - Navn på type journalpost
   * - **Arkivenhet**
     - 
     - 
     - *journalpost*
   * - **Kilde**
     - 
     - 
     - Registreres automatisk av systemet eller manuelt
   * - **Arv**
     - 
     - 
     - Nei
   * - **Betingelser**
     - 
     - 
     - Obligatoriske verdier:

       - "Inngående dokument"

       - "Utgående dokument"

       - "Organinternt dokument for oppfølging"

       - "Organinternt dokument uten oppfølging"

       - "Saksframlegg"
   * - **Kommentarer**
     - 
     - 
     - 

.. list-table::
   :widths: 4 9 6 53

   * - **Nr**
     - **M083**
     - **Navn**
     - **dokumenttype**
   * - **Definisjon**
     - 
     - 
     - Beskrivelse av type dokument
   * - **Arkivenhet**
     - 
     - 
     - *dokumentbeskrivelse*
   * - **Kilde**
     - 
     - 
     - Registreres automatisk av systemet eller manuelt
   * - **Arv**
     - 
     - 
     - Nei
   * - **Betingelser**
     - 
     - 
     - Ingen obligatoriske typer. Aktuelle verdier for å beskrive
       dokumentet kan f.eks. være:

       - "Brev"

       - "Rundskriv"

       - "Faktura"

       - "Ordrebekreftelser"
   * - **Kommentarer**
     - 
     - 
     - 
   * - **Nr**
     - **M084**
     - **Navn**
     - **merknadstype**
   * - **Definisjon**
     - 
     - 
     - Beskrivelse av type merknad
   * - **Arkivenhet**
     - 
     - 
     - *mappe, registrering* og *dokumentbeskrivelse*
   * - **Kilde**
     - 
     - 
     - 
   * - **Arv**
     - 
     - 
     - Nei
   * - **Betingelser**
     - 
     - 
     - Ingen obligatoriske typer. Aktuelle verdier kan f.eks. være:

       - "Merknad fra saksbehandler"

       - "Merknad fra leder"

       - "Merknad fra arkivansvarlig"
   * - **Kommentarer**
     - 
     - 
     - 

.. list-table::
   :widths: 4 9 6 53

   * - **Nr**
     - **M085**
     - **Navn**
     - **moeteregistreringstype**
   * - **Definisjon**
     - 
     - 
     - Navn på type møteregistrering
   * - **Arkivenhet**
     - 
     - 
     - *moeteregistrering*
   * - **Kilde**
     - 
     - 
     - 
   * - **Arv**
     - 
     - 
     - Nei
   * - **Betingelser**
     - 
     - 
     - Ingen obligatoriske typer. Aktuelle verdier kan f.eks. være:

       - "Møteinnkallelse"

       - "Saksliste"

       - "Saksframlegg"

       - "Vedlegg til møtesak"
   * - **Kommentarer**
     - 
     - 
     - 

.. list-table::
   :widths: 4 9 6 53

   * - **Nr**
     - **M086**
     - **Navn**
     - **klassifikasjonstype**
   * - **Definisjon**
     - 
     - 
     - Type klassifikasjonssystem
   * - **Arkivenhet**
     - 
     - 
     - *klassifikasjonssystem*
   * - **Kilde**
     - 
     - 
     - Registreres manuelt ved opprettelse av *klassifikasjonssystem*
   * - **Arv**
     - 
     - 
     - Nei
   * - **Betingelser**
     - 
     - 
     - Ingen obligatoriske typer. Aktuelle verdier kan f.eks. være:

       - "Funksjonsbasert, hierarkisk"

       - "Emnebasert, hierarkisk arkivnøkkel"

       - "Emnebasert, ett nivå"

       - "K-koder"

       - "Mangefasettert, ikke hierarki"

       - "Objektbasert"

       - "Fødselsnummer"

       - "Gårds- og bruksnummer" (matrikkel)

       I denne versjonen av standarden er personidentifikasjon og
       matrikkel tatt inn som egne metadata, noe som gjør det mindre
       aktuelt å bruke disse som klassifikasjon, selv om det fortsatt er
       mulig.
   * - **Kommentarer**
     - 
     - 
     - 

.. list-table::
   :widths: 4 9 6 53

   * - **Nr**
     - **M087**
     - **Navn**
     - **korrespondanseparttype**
   * - **Definisjon**
     - 
     - 
     - Type korrespondansepart
   * - **Arkivenhet**
     - 
     - 
     - *registrering*
   * - **Kilde**
     - 
     - 
     - Registreres automatisk knyttet til funksjonalitet i forbindelse
       med opprettelse av journalpost, kan også registreres manuelt
   * - **Arv**
     - 
     - 
     - Nei
   * - **Betingelser**
     - 
     - 
     - Obligatoriske verdier:

       - "Avsender"

       - "Mottaker"

       - "Kopimottaker"

       - "Gruppemottaker"

       - "Intern avsender"

       - "Intern mottaker"
   * - **Kommentarer**
     - 
     - 
     - Korrespondansetype forekommer én gang innenfor objektet
       korrespondansepart, men denne kan forekomme flere ganger innenfor
       en journalpost.

.. list-table::
   :widths: 4 9 6 53

   * - **Nr**
     - **M088**
     - **Navn**
     - **moetesakstype**
   * - **Definisjon**
     - 
     - 
     - Navn på type møtesak
   * - **Arkivenhet**
     - 
     - 
     - *moeteregistrering*
   * - **Kilde**
     - 
     - 
     - 
   * - **Arv**
     - 
     - 
     - Nei
   * - **Betingelser**
     - 
     - 
     - Foreslåtte verdier:

       - "Politisk sak"

       - "Delegert møtesak"

       - "Referatsak"

       - "Interpellasjon"
   * - **Kommentarer**
     - 
     - 
     - 

.. list-table::
   :widths: 4 9 6 53

   * - **Nr**
     - **M089**
     - **Navn**
     - **slettingstype**
   * - **Definisjon**
     - 
     - 
     - Beskrivelse av hvilket objekt som er slettet
   * - **Arkivenhet**
     - 
     - 
     - *dokumentbeskrivelse*
   * - **Kilde**
     - 
     - 
     - 
   * - **Arv**
     - 
     - 
     - Nei
   * - **Betingelser**
     - 
     - 
     - Obligatoriske verdier:

       - "Sletting av produksjonsformat"

       - "Sletting av tidligere versjon"

       - "Sletting av variant med sladdet informasjon"
   * - **Kommentarer**
     - 
     - 
     - Siste versjon av et dokument skal vanligvis ikke kunne slettes.
       Sletting av innholdet i en arkivdel skal bare kunne utføres av
       autorisert personale.

Datoer
------

.. list-table::
   :widths: 4 9 6 53

   * - **Nr**
     - **M100**
     - **Navn**
     - **saksdato**
   * - **Definisjon**
     - 
     - 
     - Datoen saken er opprettet
   * - **Arkivenhet**
     - 
     - 
     - *saksmappe*
   * - **Kilde**
     - 
     - 
     - Settes automatisk til samme dato som *M600 opprettetDato*
   * - **Arv**
     - 
     - 
     - Nei
   * - **Betingelser**
     - 
     - 
     - Skal kunne endres inntil saksmappen avsluttes
   * - **Kommentarer**
     - 
     - 
     - 

.. list-table::
   :widths: 4 9 6 53

   * - **Nr**
     - **M101**
     - **Navn**
     - **Journaldato**
   * - **Definisjon**
     - 
     - 
     - Datoen journalposten er journalført
   * - **preseArkivenhet**
     - 
     - 
     - *Journalpost*
   * - **Kilde**
     - 
     - 
     - Settes automatisk når journalstatus settes til journalført.
   * - **Arv**
     - 
     - 
     - Nei
   * - **Betingelser**
     - 
     - 
     - Skal kunne endres inntil arkivering
   * - **Kommentarer**
     - 
     - 
     - 

.. list-table::
   :widths: 4 9 6 53

   * - **Nr**
     - **M102**
     - **Navn**
     - **Moetedato**
   * - **Definisjon**
     - 
     - 
     - Datoen når et utvalgsmøte blir avholdt
   * - **Arkivenhet**
     - 
     - 
     - *Moetemappe*
   * - **Kilde**
     - 
     - 
     - Registreres ved opprettelsen av en møtemappe.
   * - **Arv**
     - 
     - 
     - Nei
   * - **Betingelser**
     - 
     - 
     - Skal kunne endres inntil mappen avsluttes.
   * - **Kommentarer**
     - 
     - 
     - 

.. list-table::
   :widths: 4 9 6 53

   * - **Nr**
     - **M103**
     - **Navn**
     - **dokumentetsDato**
   * - **Definisjon**
     - 
     - 
     - Dato som er påført selve dokumentet.
   * - **Arkivenhet**
     - 
     - 
     - *journalpost*
   * - **Kilde**
     - 
     - 
     - Datoen hentes automatisk fra dokumentet, eller registreres
       manuelt.
   * - **Arv**
     - 
     - 
     - Nei
   * - **Betingelser**
     - 
     - 
     - Skal kunne endres inntil arkivering
   * - **Kommentarer**
     - 
     - 
     - Kan brukes både for inngående, utgående og organinterne
       dokumenter.

.. list-table::
   :widths: 4 9 6 53

   * - **Nr**
     - **M104**
     - **Navn**
     - **mottattDato**
   * - **Definisjon**
     - 
     - 
     - Dato et eksternt dokument ble mottatt
   * - **Arkivenhet**
     - 
     - 
     - *journalpost*
   * - **Kilde**
     - 
     - 
     - Registreres manuelt eller automatisk av systemet ved elektronisk
       kommunikasjon
   * - **Arv**
     - 
     - 
     - Nei
   * - **Betingelser**
     - 
     - 
     - Bør ikke kunne endres ved automatisk registrering, dato for
       mottak av manuelt registrerte dokumenter skal kunne endres inntil
       arkivering
   * - **Kommentarer**
     - 
     - 
     - Merk at mottattDato ikke behøver å være identisk med *M600
       opprettetDato*

.. list-table::
   :widths: 4 9 6 53

   * - **Nr**
     - **M105**
     - **Navn**
     - **sendtDato**
   * - **Definisjon**
     - 
     - 
     - Dato et internt produsert dokument ble sendt/ekspedert
   * - **Arkivenhet**
     - 
     - 
     - *journalpost*
   * - **Kilde**
     - 
     - 
     - Registreres manuelt eller automatisk av systemet ved elektronisk
       kommunikasjon
   * - **Arv**
     - 
     - 
     - Nei
   * - **Betingelser**
     - 
     - 
     - Skal ikke kunne endres ved automatisk registrering, dato for
       forsendelse av manuelt registrerte dokumenter skal kunne endres
       inntil arkivering
   * - **Kommentarer**
     - 
     - 
     - 

.. list-table::
   :widths: 4 9 6 53

   * - **Nr**
     - **M106**
     - **Navn**
     - **utlaantDato**
   * - **Definisjon**
     - 
     - 
     - Dato når en fysisk saksmappe eller journalpost ble utlånt
   * - **Arkivenhet**
     - 
     - 
     - *saksmappe, journalpost*
   * - **Kilde**
     - 
     - 
     - Registreres manuelt ved utlån
   * - **Arv**
     - 
     - 
     - Nei
   * - **Betingelser**
     - 
     - 
     - Utlån skal også kunne registreres etter at en saksmappe er
       avsluttet, eller etter at dokumentene i en journalpost ble
       arkivert.
   * - **Kommentarer**
     - 
     - 
     - Det er ikke spesifisert noen dato for tilbakelevering.
       Tilbakelevering kan markeres ved at *M106* *utlaantDato* slettes.
       Det er ingen krav om obligatorisk logging av utlån av fysiske
       dokumenter.

.. list-table::
   :widths: 4 9 6 53

   * - **Nr**
     - **M107**
     - **Navn**
     - **arkivperiodeStartDato**
   * - **Definisjon**
     - 
     - 
     - Dato for starten av en arkivperiode
   * - **Arkivenhet**
     - 
     - 
     - *arkivdel*
   * - **Kilde**
     - 
     - 
     - Settes automatisk til samme dato som *M600 opprettetDato*
   * - **Arv**
     - 
     - 
     - Nei
   * - **Betingelser**
     - 
     - 
     - Skal kunne endres manuelt
   * - **Kommentarer**
     - 
     - 
     - Det kan tenkes tilfeller hvor startdatoen ikke er identisk med
       datoen arkivdelen ble opprettet

.. list-table::
   :widths: 4 9 6 53

   * - **Nr**
     - **M108**
     - **Navn**
     - **arkivperiodeSluttDato**
   * - **Definisjon**
     - 
     - 
     - Dato for slutten av en arkivperiode
   * - **Arkivenhet**
     - 
     - 
     - *arkivdel*
   * - **Kilde**
     - 
     - 
     - Settes automatisk til samme dato som *M602 avsluttetDato*
   * - **Arv**
     - 
     - 
     - Nei
   * - **Betingelser**
     - 
     - 
     - Skal kunne endres manuelt.
   * - **Kommentarer**
     - 
     - 
     - Det kan forekomme tilfeller hvor sluttdatoen ikke er identisk med
       datoen arkivdelen ble avsluttet.

.. list-table::
   :widths: 4 9 6 53

   * - **Nr**
     - **M109**
     - **Navn**
     - **forfallsdato**
   * - **Definisjon**
     - 
     - 
     - Dato som angir fristen for når et inngående dokument må være
       besvart
   * - **Arkivenhet**
     - 
     - 
     - *journalpost*
   * - **Kilde**
     - 
     - 
     - Registreres manuelt
   * - **Arv**
     - 
     - 
     - Nei
   * - **Betingelser**
     - 
     - 
     - 
   * - **Kommentarer**
     - 
     - 
     - Forfallsdato kan være angitt som en betingelse i det inngående
       dokumentet, men kan også angis på grunnlag av M104 mottattDato
       eller M103 dokumentetsDato

.. list-table::
   :widths: 4 9 6 53

   * - **Nr**
     - **M110**
     - **Navn**
     - **offentlighetsvurdertDato**
   * - **Definisjon**
     - 
     - 
     - Datoen da offentlighetsvurdering ble foretatt
   * - **Arkivenhet**
     - 
     - 
     - *journalpost*
   * - **Kilde**
     - 
     - 
     - Registreres automatisk knyttet til funksjonalitet for skjerming
   * - **Arv**
     - 
     - 
     - Nei
   * - **Betingelser**
     - 
     - 
     - 
   * - **Kommentarer**
     - 
     - 
     - 

.. list-table::
   :widths: 4 9 6 53

   * - **Nr**
     - **M111**
     - **Navn**
     - **presedensDato**
   * - **Definisjon**
     - 
     - 
     - Datoen på presedensen
   * - **Arkivenhet**
     - 
     - 
     - *saksmappe* eller *journalpost*
   * - **Kilde**
     - 
     - 
     - Registreres ved opprettelse av presedens.
   * - **Arv**
     - 
     - 
     - Nei
   * - **Betingelser**
     - 
     - 
     - 
   * - **Kommentarer**
     - 
     - 
     - 

.. list-table::
   :widths: 4 9 6 53

   * - **Nr**
     - **M112**
     - **Navn**
     - **journalStartDato**
   * - **Definisjon**
     - 
     - 
     - Startdato for journalperiodene som inngår i avleveringspakken.
   * - **Arkivenhet**
     - 
     - 
     - Egne filer med journalutskrift for løpende og offentlig journal:
       *loependeJournal.xml* og *offentligJournal.xml*.
   * - **Kilde**
     - 
     - 
     - Registreres når avleveringspakken produseres
   * - **Arv**
     - 
     - 
     - 
   * - **Betingelser**
     - 
     - 
     - Startdato skal selekteres på *M101 journaldato*
   * - **Kommentarer**
     - 
     - 
     - Startdatoen vil vanligvis være identisk med *M107
       arkivperiodeStartdato*

.. list-table::
   :widths: 4 9 6 53

   * - **Nr**
     - **M113**
     - **Navn**
     - **journalSluttDato**
   * - **Definisjon**
     - 
     - 
     - Sluttdato for journalperiodene som inngår i avleveringspakken.
   * - **Arkivenhet**
     - 
     - 
     - Egne filer med journalutskrift for løpende og offentlig journal:
       *loependeJournal.xml* og *offentligJournal.xml*.
   * - **Kilde**
     - 
     - 
     - Registreres når avleveringspakken produseres
   * - **Arv**
     - 
     - 
     - 
   * - **Betingelser**
     - 
     - 
     - Sluttdato skal selekteres på *M101 journaldato*
   * - **Kommentarer**
     - 
     - 
     - Sluttdatoen vil vanligvis være identisk med *M108
       arkivperiodeSluttdato*

.. list-table::
   :widths: 4 9 6 53

   * - **Nr**
     - **M114**
     - **Navn**
     - **avleveringspakkeStartDato**
   * - **Definisjon**
     - 
     - 
     - Startdato for produksjon av avleveringspakken.
   * - **Arkivenhet/objekt**
     - 
     - 
     - Overordnet informasjon om innholdet i avleveringspakken.
   * - **Kilde**
     - 
     - 
     - Registreres når avleveringspakken produseres
   * - **Arv**
     - 
     - 
     - Nei
   * - **Betingelser**
     - 
     - 
     - 
   * - **Kommentarer**
     - 
     - 
     - 

.. list-table::
   :widths: 4 9 6 53

   * - **Nr**
     - **M115**
     - **Navn**
     - **avleveringspakkeSluttDato**
   * - **Definisjon**
     - 
     - 
     - Sluttdato for produksjon av avleveringspakken.
   * - **Arkivenhet/objekt**
     - 
     - 
     - Overordnet informasjon om innholdet i avleveringspakken.
   * - **Kilde**
     - 
     - 
     - Registreres når avleveringspakken produseres
   * - **Arv**
     - 
     - 
     - Nei
   * - **Betingelser**
     - 
     - 
     - 
   * - **Kommentarer**
     - 
     - 
     - 

Referanser
----------

.. list-table::
   :widths: 4 9 6 53

   * - **Nr**
     - **M202**
     - **Navn**
     - **referanseForloeper**
   * - **Definisjon**
     - 
     - 
     - Referanse til den arkivdelen som er forløper for denne
       arkivdelen, dvs. inneholder forrige arkivperiode.
   * - **Arkivenhet**
     - 
     - 
     - *arkivdel*
   * - **Kilde**
     - 
     - 
     - Registreres automatisk når arkivdelen som er arvtaker opprettes
   * - **Arv**
     - 
     - 
     - Nei
   * - **Betingelser**
     - 
     - 
     - 
   * - **Kommentarer**
     - 
     - 
     - 

.. list-table::
   :widths: 4 9 6 53

   * - **Nr**
     - **M203**
     - **Navn**
     - **referanseArvtaker**
   * - **Definisjon**
     - 
     - 
     - Referanse til den arkivdelen som er arvtaker for denne
       arkivdelen, dvs. inneholder neste arkivperiode.
   * - **Arkivenhet**
     - 
     - 
     - *arkivdel*
   * - **Kilde**
     - 
     - 
     - Registreres når det opprettes en arkivdel som defineres som
       arvtaker til en eksisterende arkivdel
   * - **Arv**
     - 
     - 
     - Nei
   * - **Betingelser**
     - 
     - 
     - 
   * - **Kommentarer**
     - 
     - 
     - 

.. list-table::
   :widths: 4 9 6 53

   * - **Nr**
     - **M208**
     - **Navn**
     - **referanseArkivdel**
   * - **Definisjon**
     - 
     - 
     - Referanse til arkivdelen som denne arkivenheten er tilknyttet
   * - **Arkivenhet**
     - 
     - 
     - *mappe, registrering, dokumentbeskrivelse*
   * - **Kilde**
     - 
     - 
     - Registreres automatisk, kan overstyres manuelt
   * - **Arv**
     - 
     - 
     - Nei
   * - **Betingelser**
     - 
     - 
     - 
   * - **Kommentarer**
     - 
     - 
     - Mapper, registreringer eller dokumentbeskrivelser som skal ha
       annen skjerming, kassasjonsbestemmelse eller dokumentmedium
       (fysisk/elektronisk) enn resten av dokumentene som tilhører
       arkivdelen, kan ha referanse til en annen arkivdel som inneholder
       informasjon om disse "unntakene". Opplysninger om skjerming,
       kassasjonsbestemmelse og dokumentmedium skal arves fra
       arkivenheten det refereres til. Slik arv kan da overstyre arven
       gjennom selve arkivstrukturen.

.. list-table::
   :widths: 4 9 6 53

   * - **Nr**
     - **M209**
     - **Navn**
     - **referanseSekundaerKlassifikasjon**
   * - **Definisjon**
     - 
     - 
     - Referanse til sekundærklassifikasjon. Kan også referere til flere
       enn én sekundær klassifikasjon (tertiærklassifikasjon osv.)
   * - **Arkivenhet**
     - 
     - 
     - *mappe, registrering*
   * - **Kilde**
     - 
     - 
     - Registreres ved klassifikasjon
   * - **Arv**
     - 
     - 
     - Nei
   * - **Betingelser**
     - 
     - 
     - 
   * - **Kommentarer**
     - 
     - 
     - Kan også brukes for å bygge opp mangefasettert klassifikasjon.

.. list-table::
   :widths: 4 9 6 53

   * - **Nr**
     - **M210**
     - **Navn**
     - **referanseTilMappe**
   * - **Definisjon**
     - 
     - 
     - Kryssreferanse til en *mappe* fra en annen *mappe* eller
       *registrering*
   * - **Arkivenhet**
     - 
     - 
     - *mappe, registrering*
   * - **Kilde**
     - 
     - 
     - Registreres automatisk når kryssreferanse opprettes
   * - **Arv**
     - 
     - 
     - Nei
   * - **Betingelser**
     - 
     - 
     - 
   * - **Kommentarer**
     - 
     - 
     - 

.. list-table::
   :widths: 4 9 6 53

   * - **Nr**
     - **M212**
     - **Navn**
     - **referanseTilRegistrering**
   * - **Definisjon**
     - 
     - 
     - Kryssreferanse til en *registrering* fra en annen *registrering*
       eller *mappe*
   * - **Arkivenhet**
     - 
     - 
     - *mappe*, *registrering*
   * - **Kilde**
     - 
     - 
     - Registreres automatisk når en kryssreferanse opprettes
   * - **Arv**
     - 
     - 
     - Nei
   * - **Betingelser**
     - 
     - 
     - 
   * - **Kommentarer**
     - 
     - 
     - 
   * - **Nr**
     - **M215**
     - **Navn**
     - **referanseAvskrivesAvJournalpost**
   * - **Definisjon**
     - 
     - 
     - Referanse til en eller flere journalposter som avskriver denne
       journalposten
   * - **Arkivenhet**
     - 
     - 
     - *journalpost*
   * - **Kilde**
     - 
     - 
     - Registreres manuelt eller automatisk ved avskrivning
   * - **Arv**
     - 
     - 
     - Nei
   * - **Betingelser**
     - 
     - 
     - 
   * - **Kommentarer**
     - 
     - 
     - 

.. list-table::
   :widths: 4 9 6 53

   * - **Nr**
     - **M217**
     - **Navn**
     - **tilknyttetRegistreringSom**
   * - **Definisjon**
     - 
     - 
     - Angivelse av hvilken "rolle" dokumentet har i forhold til
       registreringen
   * - **Arkivenhet**
     - 
     - 
     - *dokumentbeskrivelse*
   * - **Kilde**
     - 
     - 
     - Registreres automatisk eller manuelt når et dokument blir
       tilknyttet en registrering
   * - **Arv**
     - 
     - 
     - Nei
   * - **Betingelser**
     - 
     - 
     - Obligatoriske verdier:

       - "Hoveddokument"

       - "Vedlegg"
   * - **Kommentarer**
     - 
     - 
     - 

.. list-table::
   :widths: 4 9 6 53

   * - **Nr**
     - **M218**
     - **Navn**
     - **referanseDokumentfil**
   * - **Definisjon**
     - 
     - 
     - Referanse til filen som inneholder det elektroniske dokumentet
       som dokumentobjektet beskriver
   * - **Arkivenhet**
     - 
     - 
     - *dokumentobjekt*
   * - **Kilde**
     - 
     - 
     - Registreres automatisk når et dokument tilknyttes en
       registrering, når det arkiveres flere versjoner av et dokument,
       når det lages en egen variant av dokumentet og når dokumentet
       konverteres til nye formater
   * - **Arv**
     - 
     - 
     - Nei
   * - **Betingelser**
     - 
     - 
     - 
   * - **Kommentarer**
     - 
     - 
     - Referansen skal være en "sti" (dvs. også inneholde
       katalogstrukturen) til filnavnet som gjør det mulig å
       identifisere riktig fil i et arkivuttrekk. Stien skal angis
       relativt i forhold til filen *arkivstruktur.xml*.
   * - **Nr**
     - **M219**
     - **Navn**
     - **referanseTilKlasse**
   * - **Definisjon**
     - 
     - 
     - Referanse til en annen klasse
   * - **Arkivenhet**
     - 
     - 
     - *Klasse*
   * - **Kilde**
     - 
     - 
     - Registreres vanligvis manuelt når klassifikasjonssystemet
       opprettes
   * - **Arv**
     - 
     - 
     - Nei
   * - **Betingelser**
     - 
     - 
     - 

       - 
   * - **Kommentarer**
     - 
     - 
     - Kryssreferansen kan gå til en eller flere klasser innenfor samme
       klassifikasjonssystem, og til en eller flere klasser i andre
       klassifika­sjonssystem. Kan brukes for å knytte sammen beslektede
       klasser som ikke kan utledes fra det hierarkiske
       klassifikasjonssystemet.

.. list-table::
   :widths: 4 9 6 53

   * - **Nr**
     - **M221**
     - **Navn**
     - **referanseForrigeMoete**
   * - **Definisjon**
     - 
     - 
     - Referanse til forrige utvalgsmøte
   * - **Arkivenhet**
     - 
     - 
     - *Moetemappe*
   * - **Kilde**
     - 
     - 
     - Registreres manuelt
   * - **Arv**
     - 
     - 
     - Nei
   * - **Betingelser**
     - 
     - 
     - 

       - 
   * - **Kommentarer**
     - 
     - 
     - 

.. list-table::
   :widths: 4 9 6 53

   * - **Nr**
     - **M222**
     - **Navn**
     - **referanseNesteMoete**
   * - **Definisjon**
     - 
     - 
     - Referanse til neste utvalgsmøte
   * - **Arkivenhet**
     - 
     - 
     - *Moetemappe*
   * - **Kilde**
     - 
     - 
     - Registreres manuelt
   * - **Arv**
     - 
     - 
     - Nei
   * - **Betingelser**
     - 
     - 
     - 

       - 
   * - **Kommentarer**
     - 
     - 
     - 

.. list-table::
   :widths: 4 9 6 53

   * - **Nr**
     - **M223**
     - **Navn**
     - **referanseTilMoeteregistrering**
   * - **Definisjon**
     - 
     - 
     - Referanse til en annen møteregistrering
   * - **Arkivenhet**
     - 
     - 
     - *Moeteregistrering*
   * - **Kilde**
     - 
     - 
     - 
   * - **Arv**
     - 
     - 
     - Nei
   * - **Betingelser**
     - 
     - 
     - 

       - 
   * - **Kommentarer**
     - 
     - 
     - Kan brukes for å knytte sammen dokumenter som tilhører samme
       "møtesak" (Møtemappen har ikke noe eget nivå for møtesaker.)

.. list-table::
   :widths: 4 9 6 53

   * - **Nr**
     - **M224**
     - **Navn**
     - **referanseFraMoeteregistrering**
   * - **Definisjon**
     - 
     - 
     - Referanse fra en annen møteregistrering
   * - **Arkivenhet**
     - 
     - 
     - *moeteregistrering*
   * - **Kilde**
     - 
     - 
     - 
   * - **Arv**
     - 
     - 
     - Nei
   * - **Betingelser**
     - 
     - 
     - 

       - 
   * - **Kommentarer**
     - 
     - 
     - Kan brukes for å knytte sammen dokumenter som tilhører samme
       "møtesak"

Arkiv- og saksbehandlingsfunksjonalitet
---------------------------------------

.. list-table::
   :widths: 4 9 6 53

   * - **Nr**
     - **M300**
     - **Navn**
     - **dokumentmedium**
   * - **Definisjon**
     - 
     - 
     - Angivelse av om arkivenheten inneholder fysiske dokumenter,
       elektroniske dokumenter eller en blanding av fysiske og
       elektroniske dokumenter
   * - **Arkivenhet**
     - 
     - 
     - *arkiv, arkivdel, mappe, registrering, dokumentbeskrivelse*
   * - **Kilde**
     - 
     - 
     - Arves fra overordnet nivå, kan overstyres manuelt
   * - **Arv**
     - 
     - 
     - Ja
   * - **Betingelser**
     - 
     - 
     - Obligatoriske verdier:

       - "Fysisk arkiv"

       - "Elektronisk arkiv"

       - "Blandet fysisk og elektronisk arkiv"
   * - **Kommentarer**
     - 
     - 
     - Obligatorisk ved blanding av fysisk og elektronisk arkiv. Er hele
       arkivet enten fysisk eller elektronisk, er det tilstrekkelig med
       verdi på arkivnivå. Er en hel arkivdel enten fysisk eller
       elektronisk, er det tilstrekkelig å angi det på arkivdelnivå.
       Dersom underordnede arkivdeler inneholder både fysiske og
       elektroniske dokumenter, må informasjon om dette arves nedover i
       hierarkiet. Se også kommentar til *M208 referanseArkivdel.*
   * - **Nr**
     - **M301**
     - **Navn**
     - **oppbevaringssted**
   * - **Definisjon**
     - 
     - 
     - Stedet hvor de fysiske dokumentene oppbevares.
   * - **Arkivenhet**
     - 
     - 
     - *arkiv, arkivdel, mappe, registrering, dokumentbeskrivelse*
   * - **Kilde**
     - 
     - 
     - Arves fra overordnet nivå, kan overstyres manuelt
   * - **Arv**
     - 
     - 
     - Ja
   * - **Betingelser**
     - 
     - 
     - 
   * - **Kommentarer**
     - 
     - 
     - Kan være angivelse av rom, hylle, skap osv. Overordnede
       arkivenheter (f.eks. en arkivdel) kan oppbevares på flere steder.

.. list-table::
   :widths: 4 9 6 53

   * - **Nr**
     - **M302**
     - **Navn**
     - **partNavn**
   * - **Definisjon**
     - 
     - 
     - Navn på virksomhet eller person som er part
   * - **Arkivenhet**
     - 
     - 
     - *mappe, registrering, dokumentbeskrivelse*
   * - **Kilde**
     - 
     - 
     - Registreres manuelt eller automatisk fra fagsystem
   * - **Arv**
     - 
     - 
     - Nei
   * - **Betingelser**
     - 
     - 
     - 
   * - **Kommentarer**
     - 
     - 
     - 

.. list-table::
   :widths: 4 9 6 53

   * - **Nr**
     - **M303**
     - **Navn**
     - **partRolle**
   * - **Definisjon**
     - 
     - 
     - Angivelse av rollen til parten
   * - **Arkivenhet**
     - 
     - 
     - *mappe, registrering, dokumentbeskrivelse*
   * - **Kilde**
     - 
     - 
     - Registreres manuelt eller automatisk fra fagsystem
   * - **Arv**
     - 
     - 
     - Nei
   * - **Betingelser**
     - 
     - 
     - Her er det mange tenkelige roller, f.eks.

       - Klient

       - Pårørende

       - Formynder

       - Advokat
   * - **Kommentarer**
     - 
     - 
     - 

.. list-table::
   :widths: 4 9 6 53

   * - **Nr**
     - **M304**
     - **Navn**
     - **antallVedlegg**
   * - **Definisjon**
     - 
     - 
     - Antall fysiske vedlegg til et fysisk hoveddokument
   * - **Arkivenhet**
     - 
     - 
     - *journalpost*
   * - **Kilde**
     - 
     - 
     - Registreres manuelt
   * - **Arv**
     - 
     - 
     - Nei
   * - **Betingelser**
     - 
     - 
     - 
   * - **Kommentarer**
     - 
     - 
     - 

.. list-table::
   :widths: 4 9 6 53

   * - **Nr**
     - **M305**
     - **Navn**
     - **administrativEnhet**
   * - **Definisjon**
     - 
     - 
     - Navn på avdeling, kontor eller annen administrativ enhet som har
       ansvaret for saksbehandlingen.
   * - **Arkivenhet**
     - 
     - 
     - *saksmappe, journalpost, moeteregistrering*
   * - **Kilde**
     - 
     - 
     - Registreres automatisk f.eks. på grunnlag av innlogget bruker,
       kan overstyres
   * - **Arv**
     - 
     - 
     - Nei
   * - **Betingelser**
     - 
     - 
     - 
   * - **Kommentarer**
     - 
     - 
     - Merk at på journalpostnivå grupperes *administrativEnhet* sammen
       med *M307 saksbehandler* inn i korrespondansepart. Dette
       muliggjør individuell behandling når det er flere mottakere, noe
       som er særlig aktuelt ved organinterne dokumenter som skal følges
       opp.

.. list-table::
   :widths: 4 9 6 53

   * - **Nr**
     - **M306**
     - **Navn**
     - **saksansvarlig**
   * - **Definisjon**
     - 
     - 
     - Navn på person som er saksansvarlig
   * - **Arkivenhet**
     - 
     - 
     - *saksmappe*
   * - **Kilde**
     - 
     - 
     - Registreres automatisk på grunnlag av innlogget bruker eller
       annen saksbehandlingsfunksjonalitet (f.eks. saksfordeling), kan
       overstyres manuelt
   * - **Arv**
     - 
     - 
     - Ja til journalpost, jf. *M307 saksbehandler*
   * - **Betingelser**
     - 
     - 
     - 
   * - **Kommentarer**
     - 
     - 
     - 

.. list-table::
   :widths: 4 9 6 53

   * - **Nr**
     - **M307**
     - **Navn**
     - **saksbehandler**
   * - **Definisjon**
     - 
     - 
     - Navn på person som er saksbehandler
   * - **Arkivenhet**
     - 
     - 
     - *journalpost, moeteregistrering*
   * - **Kilde**
     - 
     - 
     - Registreres automatisk på grunnlag av innlogget bruker eller
       annen saksbehandlingsfunksjonalitet (f.eks. saksfordeling), kan
       overstyres manuelt.
   * - **Arv**
     - 
     - 
     - Ja fra saksmappe til journalpost, jf. *M306* *saksansvarlig.*
       Saksansvarlig og saksbehandler vil i mange tilfeller være samme
       person.
   * - **Betingelser**
     - 
     - 
     - 
   * - **Kommentarer**
     - 
     - 
     - Merk at *saksbehandler* grupperes inn i korrespondansepart på
       journalpostnivå. Se kommentar til *M305 administrativEnhet*.

.. list-table::
   :widths: 4 9 6 53

   * - **Nr**
     - **M308**
     - **Navn**
     - **journalenhet**
   * - **Definisjon**
     - 
     - 
     - Navn på enhet som har det arkivmessige ansvaret for
       kvalitetssikring av arkivdanningen, og eventuelt registrering
       (journalføring) og arkivering av fysiske dokumenter
   * - **Arkivenhet**
     - 
     - 
     - *saksmappe, journalpost*
   * - **Kilde**
     - 
     - 
     - Registreres automatisk på grunnlag av innlogget bruker, kan
       overstyres manuelt
   * - **Arv**
     - 
     - 
     - Ja fra saksmappe til journalpost
   * - **Betingelser**
     - 
     - 
     - Er ikke lenger obligatorisk i Noark 5. Journalenhet er helt
       uavhengig av administrativ enhet. Kan f.eks. brukes som
       seleksjonskriterium ved produksjon av rapporter. Det anbefales
       ikke å knytte tilgangsrettigheter til journalenhet.
   * - **Kommentarer**
     - 
     - 
     - 

.. list-table::
   :widths: 4 9 6 53

   * - **Nr**
     - **M309**
     - **Navn**
     - **utlaantTil**
   * - **Definisjon**
     - 
     - 
     - Navnet på person som har lånt en fysisk saksmappe eller dokument
   * - **Arkivenhet**
     - 
     - 
     - *saksmappe, journalpost*
   * - **Kilde**
     - 
     - 
     - Registreres manuelt ved utlån
   * - **Arv**
     - 
     - 
     - Nei
   * - **Betingelser**
     - 
     - 
     - Utlån skal også kunne registreres etter at en saksmappe er
       avsluttet, eller at dokumentene i en journalpost ble arkivert
   * - **Kommentarer**
     - 
     - 
     - 
   * - **Nr**
     - **M310**
     - **Navn**
     - **merknadstekst**
   * - **Definisjon**
     - 
     - 
     - Merknad fra saksbehandler, leder eller arkivpersonale.
   * - **Arkivenhet**
     - 
     - 
     - *mappe, registrering og dokumentbeskrivelse*
   * - **Kilde**
     - 
     - 
     - Registreres manuelt
   * - **Arv**
     - 
     - 
     - Nei
   * - **Betingelser**
     - 
     - 
     - 
   * - **Kommentarer**
     - 
     - 
     - 

.. list-table::
   :widths: 4 9 6 53

   * - **Nr**
     - **M311**
     - **Navn**
     - **presedensHjemmel**
   * - **Definisjon**
     - 
     - 
     - Lovparagrafen som saken eller journalposten danner presedens for
   * - **Arkivenhet**
     - 
     - 
     - *saksmappe eller journalpost*
   * - **Kilde**
     - 
     - 
     - Registreres manuelt ved opprettelse av presedens
   * - **Arv**
     - 
     - 
     - Nei
   * - **Betingelser**
     - 
     - 
     - 
   * - **Kommentarer**
     - 
     - 
     - 

.. list-table::
   :widths: 4 9 6 53

   * - **Nr**
     - **M312**
     - **Navn**
     - **rettskildefaktor**
   * - **Definisjon**
     - 
     - 
     - En argumentkilde som brukes til å løse rettslige problemer. En
       retts­anvender som skal ta stilling til et juridisk spørsmål, vil
       ta utgangspunkt i en rettskildefaktor.
   * - **Arkivenhet**
     - 
     - 
     - *saksmappe eller journalpost*
   * - **Kilde**
     - 
     - 
     - Registreres manuelt ved opprettelse av presedens
   * - **Arv**
     - 
     - 
     - Nei
   * - **Betingelser**
     - 
     - 
     - 
   * - **Kommentarer**
     - 
     - 
     - En rettskildefaktor kan være en lov- eller forskriftstekst,
       lovforarbeider, domstolspraksis, andre myndigheters praksis,
       privates praksis (kontraktspraksis), rettsoppfatninger, reelle
       hensyn, folkerett, EU-/ EØS-rett mv.

.. list-table::
   :widths: 4 9 6 53

   * - **Nr**
     - **M313**
     - **Navn**
     - **seleksjon**
   * - **Definisjon**
     - 
     - 
     - Beskrivelse av kriteriene som er brukt ved seleksjon av
       journalrapportenes innhold.
   * - **Arkivenhet**
     - 
     - 
     - Egne filer med journalutskrift for løpende og offentlig journal:
       *loependeJournal.xml* og *offentligJournal.xml*
   * - **Kilde**
     - 
     - 
     - 
   * - **Arv**
     - 
     - 
     - 
   * - **Betingelser**
     - 
     - 
     - 
   * - **Kommentarer**
     - 
     - 
     - Både løpende og offentlig journal er i utgangspunktet selektert
       etter journaldato. Andre kriterier kan eventuelt brukes i
       tillegg.

Møtebehandling
--------------

.. list-table::
   :widths: 4 9 6 53

   * - **Nr**
     - **M370**
     - **Navn**
     - **utvalg**
   * - **Definisjon**
     - 
     - 
     - Navn på utvalget som avholdt møte
   * - **Arkivenhet**
     - 
     - 
     - *moetemappe*
   * - **Kilde**
     - 
     - 
     - Registreres ved opprettelsen av møtemappen
   * - **Arv**
     - 
     - 
     - Nei
   * - **Betingelser**
     - 
     - 
     - 
   * - **Kommentarer**
     - 
     - 
     - 

.. list-table::
   :widths: 4 9 6 53

   * - **Nr**
     - **M371**
     - **Navn**
     - **moetested**
   * - **Definisjon**
     - 
     - 
     - Sted hvor møtet ble avholdt
   * - **Arkivenhet**
     - 
     - 
     - *moetemappe*
   * - **Kilde**
     - 
     - 
     - Registreres manuelt ved opprettelsen av møtemappen
   * - **Arv**
     - 
     - 
     - Nei
   * - **Betingelser**
     - 
     - 
     - 
   * - **Kommentarer**
     - 
     - 
     - 

.. list-table::
   :widths: 4 9 6 53

   * - **Nr**
     - **M372**
     - **Navn**
     - **moetedeltakerNavn**
   * - **Definisjon**
     - 
     - 
     - Navn på person som var til stedet på møtet
   * - **Arkivenhet**
     - 
     - 
     - *moetemappe*
   * - **Kilde**
     - 
     - 
     - 
   * - **Arv**
     - 
     - 
     - Nei
   * - **Betingelser**
     - 
     - 
     - 
   * - **Kommentarer**
     - 
     - 
     - 

.. list-table::
   :widths: 4 9 6 53

   * - **Nr**
     - **M373**
     - **Navn**
     - **moetedeltakerFunksjon**
   * - **Definisjon**
     - 
     - 
     - Funksjon eller rolle til personen som deltok på møtet
   * - **Arkivenhet**
     - 
     - 
     - *moetemappe*
   * - **Kilde**
     - 
     - 
     - 
   * - **Arv**
     - 
     - 
     - Nei
   * - **Betingelser**
     - 
     - 
     - Ingen obligatoriske typer. Aktuelle verdier kan f.eks. være:

       - "Møteleder"

       - "Referent"
   * - **Kommentarer**
     - 
     - 
     - 
   * - 
     - 
     - 
     - 

Korrespondanse
--------------

.. list-table::
   :widths: 4 9 6 53

   * - **Nr**
     - **M400**
     - **Navn**
     - **korrespondansepartNavn**
   * - **Definisjon**
     - 
     - 
     - Navn på person eller organisasjon som er avsender eller mottaker
       av dokumentet
   * - **Arkivenhet**
     - 
     - 
     - *Korrespondansepart*
   * - **Kilde**
     - 
     - 
     - Registreres manuelt eller automatisk fra dokumentet
   * - **Arv**
     - 
     - 
     - Nei
   * - **Betingelser**
     - 
     - 
     - 
   * - **Kommentarer**
     - 
     - 
     - Navn på korrespondansepart forekommer én gang innenfor objektet
       korrespondansepart, men denne kan forekomme flere ganger innenfor
       en journalpost. De samme gjelder alle elementene nedenfor.

.. list-table::
   :widths: 4 9 6 53

   * - **Nr**
     - **M406**
     - **Navn**
     - **postadresse**
   * - **Definisjon**
     - 
     - 
     - Postadressen til en avsender /mottaker eller part
   * - **Arkivenhet**
     - 
     - 
     - *korrespondansepart, part*
   * - **Kilde**
     - 
     - 
     - Registreres med informasjon hentet fra dokumentet
   * - **Arv**
     - 
     - 
     - Nei
   * - **Betingelser**
     - 
     - 
     - 
   * - **Kommentarer**
     - 
     - 
     - En postadresse kan angis som flere elementer ("adresselinjer"),
       noe som kan være aktuelt ved bestemte utenlandske adresser

.. list-table::
   :widths: 4 9 6 53

   * - **Nr**
     - **M407**
     - **Navn**
     - **postnummer**
   * - **Definisjon**
     - 
     - 
     - Postnummeret til en avsender /mottaker eller part
   * - **Arkivenhet**
     - 
     - 
     - *korrespondansepart, part*
   * - **Kilde**
     - 
     - 
     - Registreres manuelt eller automatisk fra dokumentet
   * - **Arv**
     - 
     - 
     - Nei
   * - **Betingelser**
     - 
     - 
     - 
   * - **Kommentarer**
     - 
     - 
     - 

.. list-table::
   :widths: 4 9 6 53

   * - **Nr**
     - **M408**
     - **Navn**
     - **poststed**
   * - **Definisjon**
     - 
     - 
     - Poststedet til en avsender/mottaker eller part
   * - **Arkivenhet**
     - 
     - 
     - *korrespondansepart, part*
   * - **Kilde**
     - 
     - 
     - Registreres manuelt eller automatisk fra dokumentet
   * - **Arv**
     - 
     - 
     - Nei
   * - **Betingelser**
     - 
     - 
     - 
   * - **Kommentarer**
     - 
     - 
     - 

.. list-table::
   :widths: 4 9 6 53

   * - **Nr**
     - **M409**
     - **Navn**
     - **land**
   * - **Definisjon**
     - 
     - 
     - Land dersom adressen er i utlandet
   * - **Arkivenhet**
     - 
     - 
     - *korrespondansepart, part*
   * - **Kilde**
     - 
     - 
     - Registreres manuelt eller automatisk fra dokumentet
   * - **Arv**
     - 
     - 
     - Nei
   * - **Betingelser**
     - 
     - 
     - 
   * - **Kommentarer**
     - 
     - 
     - 

.. list-table::
   :widths: 4 9 6 53

   * - **Nr**
     - **M410**
     - **Navn**
     - **epostadresse**
   * - **Definisjon**
     - 
     - 
     - E-postadressen til en avsender/mottaker eller part
   * - **Arkivenhet**
     - 
     - 
     - *korrespondansepart, part*
   * - **Kilde**
     - 
     - 
     - Registreres manuelt eller automatisk fra dokumentet
   * - **Arv**
     - 
     - 
     - Nei
   * - **Betingelser**
     - 
     - 
     - 
   * - **Kommentarer**
     - 
     - 
     - 

.. list-table::
   :widths: 4 9 6 53

   * - **Nr**
     - **M411**
     - **Navn**
     - **telefonnummer**
   * - **Definisjon**
     - 
     - 
     - Telefonnummeret til en avsender/mottaker eller part
   * - **Arkivenhet**
     - 
     - 
     - *korrespondansepart, part*
   * - **Kilde**
     - 
     - 
     - Registreres manuelt eller automatisk
   * - **Arv**
     - 
     - 
     - Nei
   * - **Betingelser**
     - 
     - 
     - 
   * - **Kommentarer**
     - 
     - 
     - 

.. list-table::
   :widths: 4 9 6 53

   * - **Nr**
     - **M412**
     - **Navn**
     - **kontaktperson**
   * - **Definisjon**
     - 
     - 
     - Kontaktperson hos en organisasjon som er avsender eller mottaker,
       eller part
   * - **Arkivenhet**
     - 
     - 
     - *korrespondansepart, part*
   * - **Kilde**
     - 
     - 
     - Registreres manuelt eller automatisk
   * - **Arv**
     - 
     - 
     - Nei
   * - **Betingelser**
     - 
     - 
     - 
   * - **Kommentarer**
     - 
     - 
     - 

.. list-table::
   :widths: 4 9 6 53

   * - **Nr**
     - **M413**
     - **Navn**
     - **eksternReferanse**
   * - **Definisjon**
     - 
     - 
     - «Vår referanse» på inngående journalposter og «Deres referanse»
       på utgående journalposter
   * - **Arkivenhet/objekt**
     - 
     - 
     - Journalpost
   * - **Kilde**
     - 
     - 
     - Registreres manuelt eller automatisk
   * - **Arv**
     - 
     - 
     - Nei
   * - **Betingelser**
     - 
     - 
     - 
   * - **Kommentarer**
     - 
     - 
     - 

.. _section-4:

Bevaring og kassasjon
---------------------

.. list-table::
   :widths: 4 9 6 53

   * - **Nr**
     - **M450**
     - **Navn**
     - **kassasjonsvedtak**
   * - **Definisjon**
     - 
     - 
     - Handling som skal utføres ved bevaringstidens slutt.
   * - **Arkivenhet**
     - 
     - 
     - *arkivdel, klasse, mappe, registrering, dokument­beskrivelse*
   * - **Kilde**
     - 
     - 
     - Registreres manuelt ved opprettelse av *arkivdel* eller *klasse*.
       Arves til underliggende enheter, men kan endres manuelt.
   * - **Arv**
     - 
     - 
     - Ja
   * - **Betingelser**
     - 
     - 
     - Obligatoriske verdier:

       - "Kasseres",

       - "Vurderes senere"

       Valgfri verdi:

       - "Bevares"
   * - **Kommentarer**
     - 
     - 
     - 

.. list-table::
   :widths: 4 9 6 53

   * - **Nr**
     - **M451**
     - **Navn**
     - **bevaringstid**
   * - **Definisjon**
     - 
     - 
     - Antall år dokumentene som tilhører denne arkivdelen skal bevares.
   * - **Arkivenhet**
     - 
     - 
     - *arkivdel, klasse, mappe, registrering, dokument­beskrivelse*
   * - **Kilde**
     - 
     - 
     - Registreres ved opprettelse av *arkivdel* eller *klasse*. Arves
       til underliggende enheter, men kan endres manuelt.
   * - **Arv**
     - 
     - 
     - Ja
   * - **Betingelser**
     - 
     - 
     - Knyttes til verdien «Kasseres» på M450 kassasjonsvedtak
   * - **Kommentarer**
     - 
     - 
     - Tidspunktet for når bevaringstiden starter å løpe, vil vanligvis
       være når en mappe avsluttes. Men andre regler kan være aktuelle.

.. list-table::
   :widths: 4 9 6 53

   * - **Nr**
     - **M452**
     - **Navn**
     - **kassasjonsdato**
   * - **Definisjon**
     - 
     - 
     - Dato for når dokumentene som tilhører denne arkivenheten skal
       kunne kasseres, eller vurderes for bevaring og kassasjon på ny
   * - **Arkivenhet**
     - 
     - 
     - *mappe, registrering, dokumentbeskrivelse*
   * - **Kilde**
     - 
     - 
     - Datoen beregnes automatisk på grunnlag av *M451 bevaringstid*,
       eller registreres manuelt
   * - **Arv**
     - 
     - 
     - Ja
   * - **Betingelser**
     - 
     - 
     - Knyttes til verdien «Kasseres» på M450 kassasjonsvedtak
   * - **Kommentarer**
     - 
     - 
     - 

.. list-table::
   :widths: 4 9 6 53

   * - **Nr**
     - **M453**
     - **Navn**
     - **kassasjonshjemmel**
   * - **Definisjon**
     - 
     - 
     - Angivelse av hjemmel for kassasjon
   * - **Arkivenhet**
     - 
     - 
     - *arkivdel, klasse, mappe, registrering, dokumentbeskrivelse*
   * - **Kilde**
     - 
     - 
     - Registreres ved opprettelse av *arkivdel* eller *klasse*. Arves
       til underliggende enheter, men kan endres manuelt
   * - **Arv**
     - 
     - 
     - 
   * - **Betingelser**
     - 
     - 
     - Knyttes til verdien «Kasseres» på M450 kassasjonsvedtak
   * - **Kommentarer**
     - 
     - 
     - Hjemmel kan f.eks. være Riksarkivarens bevarings- og
       kassasjons­vedtak.

Skjerming og gradering
----------------------

.. list-table::
   :widths: 4 9 6 53

   * - **Nr**
     - **M500**
     - **Navn**
     - **tilgangsrestriksjon**
   * - **Definisjon**
     - 
     - 
     - Angivelse av at dokumentene som tilhører arkivenheten ikke er
       offentlig tilgjengelig i henhold til offentlighetsloven eller av
       en annen grunn
   * - **Arkivenhet**
     - 
     - 
     - *arkivdel, klasse, mappe, registrering, dokumentbeskrivelse*
   * - **Kilde**
     - 
     - 
     - 
   * - **Arv**
     - 
     - 
     - Ja
   * - **Betingelser**
     - 
     - 
     - Obligatorisk verdi:

       "Unntatt offentlighet"

       Valgfrie verdier:

       "Personalsaker"

       "Klientsaker"

.. list-table::
   :widths: 4 9 6 53

   * - **Nr**
     - **M501**
     - **Navn**
     - **skjermingshjemmel**
   * - **Definisjon**
     - 
     - 
     - Henvisning til hjemmel (paragraf) i offentlighetsloven,
       sikkerhetsloven eller beskyttelsesinstruksen
   * - **Arkivenhet**
     - 
     - 
     - *arkivdel, klasse, mappe, registrering, dokumentbeskrivelse*
   * - **Kilde**
     - 
     - 
     - 
   * - **Arv**
     - 
     - 
     - Ja
   * - **Betingelser**
     - 
     - 
     - 
   * - **Kommentarer**
     - 
     - 
     - 

.. list-table::
   :widths: 4 9 6 53

   * - **Nr**
     - **M502**
     - **Navn**
     - **skjermingMetadata**
   * - **Definisjon**
     - 
     - 
     - Angivelse av hvilke metadataelementer som skal skjermes.
   * - **Arkivenhet**
     - 
     - 
     - *arkivdel, klasse, mappe, registrering, dokumentbeskrivelse*
   * - **Kilde**
     - 
     - 
     - 
   * - **Arv**
     - 
     - 
     - Ja
   * - **Betingelser**
     - 
     - 
     - Obligatoriske verdier:

       - "Skjerming klasseID"

       - "Skjerming tittel klasse"

       - "Skjerming tittel mappe - unntatt første linje"

       - "Skjerming tittel mappe - utvalgte ord"

       - "Skjerming navn part i sak"

       - "Skjerming tittel registrering - unntatt første linje"

       - "Skjerming tittel registrering - utvalgte ord"

       - "Skjerming navn avsender"

       - "Skjerming navn mottaker"

       - "Skjerming tittel dokumentbeskrivelse"

       - "Skjerming merknadstekst"

       - "Midlertidig skjerming"

       - «Skjerming personidentifikator»

       - «Skjerming enhetsidentifikator»
   * - **Kommentarer**
     - 
     - 
     - Skjerming av klasseID (arkivnøkkel, arkivkode) er f.eks. aktuelt
       når identifikasjonen er et fødselsnummer. Dersom utvalgte ord fra
       tittel skjermes, er metadataelementet *M025 offentligTittel*
       obligatorisk. Skjerming av navn på part i sak angis for
       *saksmappe*, skjerming av navn på avsender og mottaker angis for
       *journalpost*, skjerming av merknader angis for *saksmappe* og
       *journalpost*. Ved midlertidig skjerming skal alle metadata
       ovenfor skjermes, må bare brukes inntil skjermingsbehovet er
       vurdert.

.. list-table::
   :widths: 4 9 6 53

   * - **Nr**
     - **M503**
     - **Navn**
     - **skjermingDokument**
   * - **Definisjon**
     - 
     - 
     - Angivelse av at hele dokumentet eller deler av det må skjermes.
   * - **Arkivenhet**
     - 
     - 
     - *arkivdel, mappe, registrering, dokumentbeskrivelse*
   * - **Kilde**
     - 
     - 
     - Registreres manuelt ved valg fra liste eller annen
       funksjonalitet, kan også registreres automatisk
   * - **Arv**
     - 
     - 
     - Ja
   * - **Betingelser**
     - 
     - 
     - Obligatoriske verdier:

       - "Skjerming av hele dokumentet"

       - "Skjerming av deler av dokumentet"
   * - **Kommentarer**
     - 
     - 
     - Dersom deler av dokumentet skal skjermes, må dokumentet også
       finnes i en variant. Her må all informasjon som skal skjermes,
       være "sladdet".

.. list-table::
   :widths: 4 9 6 53

   * - **Nr**
     - **M504**
     - **Navn**
     - **skjermingsvarighet**
   * - **Definisjon**
     - 
     - 
     - Antall år skjermingen skal opprettholdes.
   * - **Arkivenhet**
     - 
     - 
     - *arkivdel, klasse, mappe, registrering, dokumentbeskrivelse*
   * - **Kilde**
     - 
     - 
     - Registreres automatisk knyttet til valg av tilgangskode, kan
       registreres manuelt.
   * - **Arv**
     - 
     - 
     - Ja
   * - **Betingelser**
     - 
     - 
     - 
   * - **Kommentarer**
     - 
     - 
     - Tidspunktet for når skjermingsvarigheten starter å løpe, vil
       vanligvis være når journalposten ble registrert, men det skal
       være mulig med andre regler.

.. list-table::
   :widths: 4 9 6 53

   * - **Nr**
     - **M505**
     - **Navn**
     - **skjermingOpphoererDato**
   * - **Definisjon**
     - 
     - 
     - Datoen skjermingen skal oppheves.
   * - **Arkivenhet**
     - 
     - 
     - *mappe, registrering, dokumentbeskrivelse*
   * - **Kilde**
     - 
     - 
     - Datoen beregnes automatisk på grunnlag av *M504
       skjermingsvarighet*
   * - **Arv**
     - 
     - 
     - Ja
   * - **Betingelser**
     - 
     - 
     - 
   * - **Kommentarer**
     - 
     - 
     - 

.. list-table::
   :widths: 4 9 6 53

   * - **Nr**
     - **M506**
     - **Navn**
     - **gradering**
   * - **Definisjon**
     - 
     - 
     - Angivelse av at dokumentene er gradert i henhold til
       sikkerhetsloven eller beskyttelsesinstruksen.
   * - **Arkivenhet**
     - 
     - 
     - *mappe, registrering, dokumentbeskrivelse*
   * - **Kilde**
     - 
     - 
     - Registreres manuelt ved valg fra liste, kan også registres
       automatisk
   * - **Arv**
     - 
     - 
     - Ja
   * - **Betingelser**
     - 
     - 
     - Obligatoriske verdier:

       - "Strengt hemmelig (sikkerhetsgrad)"

       - "Hemmelig (sikkerhetsgrad)"

       - "Konfidensielt (sikkerhetsgrad)"

       - "Begrenset (sikkerhetsgrad)"

       - "Fortrolig (beskyttelsesgrad)"

       - "Strengt fortrolig (beskyttelsesgrad)"

       Disse verdiene har et hierarkisk forhold seg i mellom
   * - **Kommentarer**
     - 
     - 
     - Dokumenter gradert "Strengt hemmelig", "Hemmelig",
       "Konfidensielt" og "Strengt fortrolig" skal føres i en egen
       journal som i sin helhet er unntatt fra innsyn.

.. list-table::
   :widths: 4 9 6 53

   * - **Nr**
     - **M507**
     - **Navn**
     - **elektroniskSignaturSikkerhetsnivaa**
   * - **Definisjon**
     - 
     - 
     - Angivelse av hvilket sikkerhetsnivå som ble brukt ved forsendelse
       og mottak av elektroniske dokumenter
   * - **Arkivenhet**
     - 
     - 
     - *journalpost, dokumentbeskrivelse, dokumentobjekt*
   * - **Kilde**
     - 
     - 
     - Registreres automatisk knyttet til funksjonalitet for elektronisk
       signatur
   * - **Arv**
     - 
     - 
     - Nei
   * - **Betingelser**
     - 
     - 
     - Aktuelle verdier:

       - "Symmetrisk kryptert"

       - "Sendt med PKI/virksomhetssertifikat"

       - "Sendt med PKI/"person standard"-sertifikat"

       - "Sendt med PKI/"person høy"-sertifikat"
   * - **Kommentarer**
     - 
     - 
     - 

.. list-table::
   :widths: 4 9 6 53

   * - **Nr**
     - **M508**
     - **Navn**
     - **elektroniskSignaturVerifisert**
   * - **Definisjon**
     - 
     - 
     - Angivelse av om et dokument er mottatt med elektronisk signatur,
       og om signaturen er verifisert.
   * - **Arkivenhet**
     - 
     - 
     - *journalpost, dokumentbeskrivelse, dokumentobjekt*
   * - **Kilde**
     - 
     - 
     - Registreres automatisk knyttet til funksjonalitet for elektronisk
       signatur
   * - **Arv**
     - 
     - 
     - Nei
   * - **Betingelser**
     - 
     - 
     - Obligatoriske verdier:

       - "Signatur påført, ikke verifisert"

       - "Signatur påført og verifisert"
   * - **Kommentarer**
     - 
     - 
     - Dersom signaturen er verifisert, skal det logges hvem som
       verifiserte den og når det skjedde

Brukeradministrasjon og administrasjonsstruktur
-----------------------------------------------

.. list-table::
   :widths: 4 9 6 53

   * - **Nr**
     - **M580**
     - **Navn**
     - **brukerNavn**
   * - **Definisjon**
     - 
     - 
     - Navn på bruker av en Noark 5-løsning
   * - **Arkivenhet**
     - 
     - 
     - Brukeradministrasjon inngår ikke i arkivstrukturen
   * - **Kilde**
     - 
     - 
     - Registreres manuelt av administrator eller hentes automatisk fra
       ekstern brukerkatalog eller tilsvarende
   * - **Arv**
     - 
     - 
     - Nei
   * - **Betingelser**
     - 
     - 
     - 
   * - **Kommentarer**
     - 
     - 
     - Navn på bruker vil registreres mange steder i arkivstrukturen,
       f.eks. som saksansvarlig eller saksbehandler, og ved forskjellige
       typer logging.

.. list-table::
   :widths: 4 9 6 53

   * - **Nr**
     - **M581**
     - **Navn**
     - **brukerRolle**
   * - **Definisjon**
     - 
     - 
     - Rollen til en bruker av en Noark 5-løsning.
   * - **Arkivenhet**
     - 
     - 
     - Brukeradministrasjon inngår ikke i arkivstrukturen
   * - **Kilde**
     - 
     - 
     - 
   * - **Arv**
     - 
     - 
     - Nei
   * - **Betingelser**
     - 
     - 
     - Ingen obligatoriske verdier. Aktuelle verdier kan være:

       - "Arkivansvarlig"

       - "Arkivpersonale"

       - "Leder"

       - "Saksbehandler"
   * - **Kommentarer**
     - 
     - 
     - 

.. list-table::
   :widths: 4 9 6 53

   * - **Nr**
     - **M582**
     - **Navn**
     - **brukerstatus**
   * - **Definisjon**
     - 
     - 
     - Status til en bruker av en Noark 5-løsning.
   * - **Arkivenhet**
     - 
     - 
     - Brukeradministrasjon inngår ikke i arkivstrukturen
   * - **Kilde**
     - 
     - 
     - 
   * - **Arv**
     - 
     - 
     - Nei
   * - **Betingelser**
     - 
     - 
     - Ingen obligatoriske verdier. Aktuelle verdier kan være:

       - "Ansatt"

         - "Sluttet"
   * - **Kommentarer**
     - 
     - 
     - 

.. list-table::
   :widths: 4 9 6 53

   * - **Nr**
     - **M583**
     - **Navn**
     - **administrativEnhetNavn**
   * - **Definisjon**
     - 
     - 
     - Navn på administrativ enhet
   * - **Arkivenhet**
     - 
     - 
     - Administrasjonsstrukturen inngår ikke i arkivstrukturen
   * - **Kilde**
     - 
     - 
     - 
   * - **Arv**
     - 
     - 
     - Nei
   * - **Betingelser**
     - 
     - 
     - 
   * - **Kommentarer**
     - 
     - 
     - Navn på administrativ enhet vil registreres flere steder i
       arkivstrukturen, f.eks. sammen med saksansvarlig eller
       saksbehandler på saksmappe eller journalpost.

.. list-table::
   :widths: 4 9 6 53

   * - **Nr**
     - **M584**
     - **Navn**
     - **administrativEnhetsstatus**
   * - **Definisjon**
     - 
     - 
     - Status til den administrative enheten
   * - **Arkivenhet**
     - 
     - 
     - Administrasjonsstrukturen inngår ikke i arkivstrukturen
   * - **Kilde**
     - 
     - 
     - Registreres manuelt av administrator
   * - **Arv**
     - 
     - 
     - Nei
   * - **Betingelser**
     - 
     - 
     - Ingen obligatoriske verdier. Aktuelle verdier kan være:

       - "Aktiv enhet"

       - "Passiv enhet"

       - «Avsluttet enhet»
   * - **Kommentarer**
     - 
     - 
     - 

.. list-table::
   :widths: 4 9 6 53

   * - **Nr**
     - **M585**
     - **Navn**
     - **referanseOverordnetEnhet**
   * - **Definisjon**
     - 
     - 
     - Referanse til enhet som er direkte overordnet denne enheten
   * - **Arkivenhet**
     - 
     - 
     - Administrasjonsstrukturen inngår ikke i arkivstrukturen
   * - **Kilde**
     - 
     - 
     - Registreres manuelt av administrator
   * - **Arv**
     - 
     - 
     - Nei
   * - **Betingelser**
     - 
     - 
     - 
   * - **Kommentarer**
     - 
     - 
     - 

Logging av hendelser
--------------------

.. list-table::
   :widths: 4 9 6 53

   * - **Nr**
     - **M600**
     - **Navn**
     - **opprettetDato**
   * - **Definisjon**
     - 
     - 
     - Dato og klokkeslett når arkivenheten ble opprettet/registrert
   * - **Arkivenhet**
     - 
     - 
     - *arkiv, arkivdel, klassifikasjonssystem, klasse, mappe,
       registrering, dokumentbeskrivelse, dokumentobjekt*, også
       *presedens*
   * - **Kilde**
     - 
     - 
     - Registreres automatisk av systemet ved opprettelse av enheten
   * - **Arv**
     - 
     - 
     - Nei
   * - **Betingelser**
     - 
     - 
     - Skal ikke kunne endres
   * - **Kommentarer**
     - 
     - 
     - 

.. list-table::
   :widths: 4 9 6 53

   * - **Nr**
     - **M601**
     - **Navn**
     - **opprettetAv**
   * - **Definisjon**
     - 
     - 
     - Navn på person eller system som opprettet/registrerte
       arkivenheten
   * - **Arkivenhet**
     - 
     - 
     - *arkiv, arkivdel, klassifikasjonssystem, klasse, mappe,
       registrering, dokumentbeskrivelse, dokumentobjekt*
   * - **Kilde**
     - 
     - 
     - Registreres automatisk av systemet ved opprettelse av enheten
   * - **Arv**
     - 
     - 
     - Nei
   * - **Betingelser**
     - 
     - 
     - Skal ikke kunne endres
   * - **Kommentarer**
     - 
     - 
     - 

.. list-table::
   :widths: 4 9 6 53

   * - **Nr**
     - **M602**
     - **Navn**
     - **avsluttetDato**
   * - **Definisjon**
     - 
     - 
     - Dato og klokkeslett når arkivenheten ble avsluttet/lukket
   * - **Arkivenhet**
     - 
     - 
     - *arkiv, arkivdel, klassifikasjonssystem, klasse og mappe*
   * - **Kilde**
     - 
     - 
     - Registreres automatisk av systemet når enheten avsluttes
   * - **Arv**
     - 
     - 
     - Nei
   * - **Betingelser**
     - 
     - 
     - Skal ikke kunne endres. Obligatorisk dersom arkivdelen er
       avsluttet.
   * - **Kommentarer**
     - 
     - 
     - 

.. list-table::
   :widths: 4 9 6 53

   * - **Nr**
     - **M603**
     - **Navn**
     - **avsluttetAv**
   * - **Definisjon**
     - 
     - 
     - Navn på person eller system som avsluttet/lukket arkivenheten
   * - **Arkivenhet**
     - 
     - 
     - *arkiv, arkivdel, klassifikasjonssystem, klasse, mappe,
       registrering, dokumentbeskrivelse*
   * - **Kilde**
     - 
     - 
     - Registreres automatisk av systemet ved avslutning av enheten
   * - **Arv**
     - 
     - 
     - Nei
   * - **Betingelser**
     - 
     - 
     - Skal ikke kunne endres. Obligatorisk dersom arkivenheten er
       avsluttet.
   * - **Kommentarer**
     - 
     - 
     - 

.. list-table::
   :widths: 4 9 6 53

   * - **Nr**
     - **M604**
     - **Navn**
     - **arkivertDato**
   * - **Definisjon**
     - 
     - 
     - Dato og klokkeslett når alle dokumentene som er tilknyttet
       registreringen ble arkivert
   * - **Arkivenhet**
     - 
     - 
     - *saksmappe*
   * - **Kilde**
     - 
     - 
     - Registreres automatisk ved utførelse av en funksjon som markerer
       at dokumentene er arkivert. For journalposter kan dette knyttes
       til endring av journalstatus.
   * - **Arv**
     - 
     - 
     - Nei
   * - **Betingelser**
     - 
     - 
     - Kan ikke endres
   * - **Kommentarer**
     - 
     - 
     - Arkivering innebærer at dokumentene blir "frosset", dvs. sperret
       for all videre redigering/endring

.. list-table::
   :widths: 4 9 6 53

   * - **Nr**
     - **M605**
     - **Navn**
     - **arkivertAv**
   * - **Definisjon**
     - 
     - 
     - Navn på person eller system som arkiverte dokumentet og frøs det
       for all videre redigering
   * - **Arkivenhet**
     - 
     - 
     - *saksmappe*
   * - **Kilde**
     - 
     - 
     - Registreres automatisk ved utførelse av en funksjon som markerer
       at dokumentene er arkivert. For journalposter kan dette knyttes
       til endring av journalstatus.
   * - **Arv**
     - 
     - 
     - Nei
   * - **Betingelser**
     - 
     - 
     - Kan ikke endres
   * - **Kommentarer**
     - 
     - 
     - 

.. list-table::
   :widths: 4 9 6 53

   * - **Nr**
     - **M609**
     - **Navn**
     - **antallJournalposter**
   * - **Definisjon**
     - 
     - 
     - Antall journalposter i journalrapportene
   * - **Arkivenhet**
     - 
     - 
     - Egne filer med journalutskrift for løpende og offentlig journal:
       *loependeJournal.xml* og *offentligJournal.xml*.
   * - **Kilde**
     - 
     - 
     - Registreres automatisk ved produksjon av avleveringsuttrekk
   * - **Arv**
     - 
     - 
     - Nei
   * - **Betingelser**
     - 
     - 
     - Kan ikke endres
   * - **Kommentarer**
     - 
     - 
     - 

.. list-table::
   :widths: 4 9 6 53

   * - **Nr**
     - **M611**
     - **Navn**
     - **merknadsdato**
   * - **Definisjon**
     - 
     - 
     - Dato og klokkeslett når merknaden ble registrert
   * - **Arkivenhet**
     - 
     - 
     - *mappe, registrering og dokumentbeskrivelse*
   * - **Kilde**
     - 
     - 
     - Registreres automatisk av systemet
   * - **Arv**
     - 
     - 
     - Nei
   * - **Betingelser**
     - 
     - 
     - Kan ikke endres
   * - **Kommentarer**
     - 
     - 
     - 

.. list-table::
   :widths: 4 9 6 53

   * - **Nr**
     - **M612**
     - **Navn**
     - **merknadRegistrertAv**
   * - **Definisjon**
     - 
     - 
     - Navn på person eller system som har registrert merknaden
   * - **Arkivenhet**
     - 
     - 
     - *mappe, registrering og dokumentbeskrivelse*
   * - **Kilde**
     - 
     - 
     - Registreres automatisk av systemet
   * - **Arv**
     - 
     - 
     - Nei
   * - **Betingelser**
     - 
     - 
     - Kan ikke endres
   * - **Kommentarer**
     - 
     - 
     - 

.. list-table::
   :widths: 4 9 6 53

   * - **Nr**
     - **M613**
     - **Navn**
     - **slettetDato**
   * - **Definisjon**
     - 
     - 
     - Dato og klokkeslett når et dokument ble slettet
   * - **Arkivenhet**
     - 
     - 
     - *arkivdel, dokumentbeskrivelse*
   * - **Kilde**
     - 
     - 
     - Registreres automatisk når en tidligere versjon eller en variant
       av et dokument slettes.
   * - **Arv**
     - 
     - 
     - Nei
   * - **Betingelser**
     - 
     - 
     - Kan ikke endres
   * - **Kommentarer**
     - 
     - 
     - Informasjon om sletting av dokumenter i produksjonsformat skal
       ikke avleveres. Sletting må ikke blandes sammen med kassasjon.

.. list-table::
   :widths: 4 9 6 53

   * - **Nr**
     - **M614**
     - **Navn**
     - **slettetAv**
   * - **Definisjon**
     - 
     - 
     - Navn på person som har utført en kontrollert sletting av
       dokumenter, eller sletting av versjoner, formater og varianter.
   * - **Arkivenhet**
     - 
     - 
     - *arkivdel, dokumentbeskrivelse*
   * - **Kilde**
     - 
     - 
     - Registreres automatisk når et dokument blir slettet
   * - **Arv**
     - 
     - 
     - Nei
   * - **Betingelser**
     - 
     - 
     - Kan ikke endres
   * - **Kommentarer**
     - 
     - 
     - Sletting må ikke blandes sammen med kassasjon.

.. list-table::
   :widths: 4 9 6 53

   * - **Nr**
     - **M615**
     - **Navn**
     - **konvertertDato**
   * - **Definisjon**
     - 
     - 
     - Dato og klokkeslett for når et dokument ble konvertert fra et
       filformat til et annet
   * - **Arkivenhet**
     - 
     - 
     - *dokumentobjekt*
   * - **Kilde**
     - 
     - 
     - Registreres automatisk ved konvertering
   * - **Arv**
     - 
     - 
     - Nei
   * - **Betingelser**
     - 
     - 
     - Kan ikke endres
   * - **Kommentarer**
     - 
     - 
     - 

.. list-table::
   :widths: 4 9 6 53

   * - **Nr**
     - **M616**
     - **Navn**
     - **konvertertAv**
   * - **Definisjon**
     - 
     - 
     - Person eller system som har foretatt konverteringen
   * - **Arkivenhet**
     - 
     - 
     - *dokumentobjekt*
   * - **Kilde**
     - 
     - 
     - Registreres automatisk ved konvertering
   * - **Arv**
     - 
     - 
     - Nei
   * - **Betingelser**
     - 
     - 
     - Kan ikke endres
   * - **Kommentarer**
     - 
     - 
     - 

.. list-table::
   :widths: 4 9 6 53

   * - **Nr**
     - **M617**
     - **Navn**
     - **avskrivningsdato**
   * - **Definisjon**
     - 
     - 
     - Dato et dokument ble avskrevet
   * - **Arkivenhet**
     - 
     - 
     - *journalpost*
   * - **Kilde**
     - 
     - 
     - Registreres automatisk nå avskrivning foretas
   * - **Arv**
     - 
     - 
     - Nei
   * - **Betingelser**
     - 
     - 
     - Kan ikke endres
   * - **Kommentarer**
     - 
     - 
     - 

.. list-table::
   :widths: 4 9 6 53

   * - **Nr**
     - **M618**
     - **Navn**
     - **avskrevetAv**
   * - **Definisjon**
     - 
     - 
     - Navn på person som har foretatt avskrivning
   * - **Arkivenhet**
     - 
     - 
     - *journalpost*
   * - **Kilde**
     - 
     - 
     - Registreres automatisk når avskrivning foretas
   * - **Arv**
     - 
     - 
     - Nei
   * - **Betingelser**
     - 
     - 
     - Kan ikke endres
   * - **Kommentarer**
     - 
     - 
     - 

.. list-table::
   :widths: 4 9 6 53

   * - **Nr**
     - **M619**
     - **Navn**
     - **avskrivningsmaate**
   * - **Definisjon**
     - 
     - 
     - Måten en journalpost har blitt avskrevet på
   * - **Arkivenhet**
     - 
     - 
     - *journalpost*
   * - **Kilde**
     - 
     - 
     - Registreres automatisk når konvertering utføres.
   * - **Arv**
     - 
     - 
     - Nei
   * - **Betingelser**
     - 
     - 
     - Obligatoriske verdier:

       - "Besvart med brev"

       - "Besvart med e-post"

       - "Besvart på telefon"

       - "Tatt til etterretning"

       - "Tatt til orientering"

       Det bør være mulig å definere egne verdier
   * - **Kommentarer**
     - 
     - 
     - 

.. list-table::
   :widths: 4 9 6 53

   * - **Nr**
     - **M620**
     - **Navn**
     - **tilknyttetDato**
   * - **Definisjon**
     - 
     - 
     - Datoen et dokument ble knyttet til en registrering
   * - **Arkivenhet**
     - 
     - 
     - *dokumentbeskrivelse*
   * - **Kilde**
     - 
     - 
     - Registreres automatisk nå tilknytning foretas
   * - **Arv**
     - 
     - 
     - Nei
   * - **Betingelser**
     - 
     - 
     - Kan ikke endres
   * - **Kommentarer**
     - 
     - 
     - 

.. list-table::
   :widths: 4 9 6 53

   * - **Nr**
     - **M621**
     - **Navn**
     - **tilknyttetAv**
   * - **Definisjon**
     - 
     - 
     - Navn på person eller system som knyttet et dokument til en
       registrering
   * - **Arkivenhet**
     - 
     - 
     - *dokumentbeskrivelse*
   * - **Kilde**
     - 
     - 
     - Registreres automatisk når tilknytning foretas
   * - **Arv**
     - 
     - 
     - Nei
   * - **Betingelser**
     - 
     - 
     - Kan ikke endres
   * - **Kommentarer**
     - 
     - 
     - 

.. list-table::
   :widths: 4 9 6 53

   * - **Nr**
     - **M622**
     - **Navn**
     - **verifisertDato**
   * - **Definisjon**
     - 
     - 
     - Dato en elektronisk signatur ble verifisert
   * - **Arkivenhet**
     - 
     - 
     - *journalpost, dokumentbeskrivelse, dokumentobjekt*
   * - **Kilde**
     - 
     - 
     - Registreres automatisk når verifisering utføres
   * - **Arv**
     - 
     - 
     - Nei
   * - **Betingelser**
     - 
     - 
     - Kan ikke endres
   * - **Kommentarer**
     - 
     - 
     - 

.. list-table::
   :widths: 4 9 6 53

   * - **Nr**
     - **M623**
     - **Navn**
     - **verifisertAv**
   * - **Definisjon**
     - 
     - 
     - Navn på person som har verifisert en elektronisk signatur
   * - **Arkivenhet**
     - 
     - 
     - *journalpost, dokumentbeskrivelse, dokumentobjekt*
   * - **Kilde**
     - 
     - 
     - Registreres automatisk når verifisering utføres
   * - **Arv**
     - 
     - 
     - Nei
   * - **Betingelser**
     - 
     - 
     - Kan ikke endres
   * - **Kommentarer**
     - 
     - 
     - 

.. list-table::
   :widths: 4 9 6 53

   * - **Nr**
     - **M624**
     - **Navn**
     - **graderingsdato**
   * - **Definisjon**
     - 
     - 
     - Dato og klokkeslett når et dokument ble gradert
   * - **Arkivenhet**
     - 
     - 
     - *mappe, registrering, dokumentbeskrivelse*
   * - **Kilde**
     - 
     - 
     - Registreres automatisk ved gradering
   * - **Arv**
     - 
     - 
     - Ja
   * - **Betingelser**
     - 
     - 
     - 
   * - **Kommentarer**
     - 
     - 
     - 

.. list-table::
   :widths: 4 9 6 53

   * - **Nr**
     - **M625**
     - **Navn**
     - **gradertAv**
   * - **Definisjon**
     - 
     - 
     - Navn på person som foretok graderingen
   * - **Arkivenhet**
     - 
     - 
     - *mappe, registrering, dokumentbeskrivelse*
   * - **Kilde**
     - 
     - 
     - Registreres automatisk ved gradering
   * - **Arv**
     - 
     - 
     - Ja
   * - **Betingelser**
     - 
     - 
     - 
   * - **Kommentarer**
     - 
     - 
     - 

.. list-table::
   :widths: 4 9 6 53

   * - **Nr**
     - **M626**
     - **Navn**
     - **nedgraderingsdato**
   * - **Definisjon**
     - 
     - 
     - Dato og klokkeslett når et dokument ble nedgradert
   * - **Arkivenhet**
     - 
     - 
     - *mappe, registrering, dokumentbeskrivelse*
   * - **Kilde**
     - 
     - 
     - Registreres automatisk ved nedgradering
   * - **Arv**
     - 
     - 
     - Nei
   * - **Betingelser**
     - 
     - 
     - 
   * - **Kommentarer**
     - 
     - 
     - 

.. list-table::
   :widths: 4 9 6 53

   * - **Nr**
     - **M627**
     - **Navn**
     - **nedgradertAv**
   * - **Definisjon**
     - 
     - 
     - Navn på person som foretok nedgraderingen
   * - **Arkivenhet**
     - 
     - 
     - *mappe, registrering, dokumentbeskrivelse*
   * - **Kilde**
     - 
     - 
     - Registreres automatisk ved nedgradering
   * - **Arv**
     - 
     - 
     - Nei
   * - **Betingelser**
     - 
     - 
     - 
   * - **Kommentarer**
     - 
     - 
     - 

.. list-table::
   :widths: 4 9 6 53

   * - **Nr**
     - **M628**
     - **Navn**
     - **presedensGodkjentDato**
   * - **Definisjon**
     - 
     - 
     - Dato og klokkeslett for når presedensen er godkjent
   * - **Arkivenhet**
     - 
     - 
     - *saksmappe* eller *journalpost*
   * - **Kilde**
     - 
     - 
     - Registreres automatisk dersom det finnes funksjonalitet for å
       godkjenne presedenser
   * - **Arv**
     - 
     - 
     - Nei
   * - **Betingelser**
     - 
     - 
     - 
   * - **Kommentarer**
     - 
     - 
     - 

.. list-table::
   :widths: 4 9 6 53

   * - **Nr**
     - **M629**
     - **Navn**
     - **presedensGodkjentAv**
   * - **Definisjon**
     - 
     - 
     - Navn på person som har godkjent presedensen
   * - **Arkivenhet**
     - 
     - 
     - *saksmappe* eller *journalpost*
   * - **Kilde**
     - 
     - 
     - Registreres automatisk dersom det finnes funksjonalitet for å
       godkjenne presedenser
   * - **Arv**
     - 
     - 
     - Nei
   * - **Betingelser**
     - 
     - 
     - 
   * - **Kommentarer**
     - 
     - 
     - 

.. list-table::
   :widths: 4 9 6 53

   * - **Nr**
     - **M630**
     - **Navn**
     - **kassertDato**
   * - **Definisjon**
     - 
     - 
     - Dato og klokkeslett når kassasjonen ble utført
   * - **Arkivenhet**
     - 
     - 
     - *dokumentbeskrivelse*
   * - **Kilde**
     - 
     - 
     - Registreres automatisk når kassasjon utføres
   * - **Arv**
     - 
     - 
     - Nei
   * - **Betingelser**
     - 
     - 
     - Skal ikke kunne endres
   * - **Kommentarer**
     - 
     - 
     - 

.. list-table::
   :widths: 4 9 6 53

   * - **Nr**
     - **M631**
     - **Navn**
     - **kassertAv**
   * - **Definisjon**
     - 
     - 
     - Navn på person som har utført kassasjonen
   * - **Arkivenhet**
     - 
     - 
     - *dokumentbeskrivelse*
   * - **Kilde**
     - 
     - 
     - Registreres automatisk når kassasjon utføres
   * - **Arv**
     - 
     - 
     - Nei
   * - **Betingelser**
     - 
     - 
     - Skal ikke kunne endres
   * - **Kommentarer**
     - 
     - 
     - 

Logging av arbeidsflyt og saksfordeling
---------------------------------------

.. list-table::
   :widths: 4 9 6 53

   * - **Nr**
     - **M660**
     - **Navn**
     - **flytTil**
   * - **Definisjon**
     - 
     - 
     - Person som har mottatt for godkjennelse et dokument som har vært
       sendt på flyt
   * - **Arkivenhet**
     - 
     - 
     - *journalpost, arkivnotat*
   * - **Kilde**
     - 
     - 
     - Registreres automatisk av funksjonalitet knyttet til arbeidsflyt
   * - **Arv**
     - 
     - 
     - Nei
   * - **Betingelser**
     - 
     - 
     - Obligatorisk dersom dokumentet har blitt sendt på flyt. Skal ikke
       kunne endres
   * - **Kommentarer**
     - 
     - 
     - 

.. list-table::
   :widths: 4 9 6 53

   * - **Nr**
     - **M661**
     - **Navn**
     - **flytMottattDato**
   * - **Definisjon**
     - 
     - 
     - Dato og klokkeslett et dokument på flyt ble mottatt
   * - **Arkivenhet**
     - 
     - 
     - *journalpost, arkivnotat*
   * - **Kilde**
     - 
     - 
     - Registreres automatisk av funksjonalitet knyttet til arbeidsflyt
   * - **Arv**
     - 
     - 
     - Nei
   * - **Betingelser**
     - 
     - 
     - Obligatorisk dersom dokumentet har blitt sendt på flyt. Skal ikke
       kunne endres.
   * - **Kommentarer**
     - 
     - 
     - 

.. list-table::
   :widths: 4 9 6 53

   * - **Nr**
     - **M662**
     - **Navn**
     - **flytSendtDato**
   * - **Definisjon**
     - 
     - 
     - Dato og klokkeslett et dokument på flyt ble sendt videre
   * - **Arkivenhet**
     - 
     - 
     - *journalpost, arkivnotat*
   * - **Kilde**
     - 
     - 
     - Registreres automatisk av funksjonalitet knyttet til arbeidsflyt
   * - **Arv**
     - 
     - 
     - Nei
   * - **Betingelser**
     - 
     - 
     - Obligatorisk dersom dokumentet har blitt sendt på flyt. Skal ikke
       kunne endres.
   * - **Kommentarer**
     - 
     - 
     - 

.. list-table::
   :widths: 4 9 6 53

   * - **Nr**
     - **M663**
     - **Navn**
     - **flytStatus**
   * - **Definisjon**
     - 
     - 
     - Godkjennelse/ikke godkjennelse av dokumentet som er sendt på flyt
   * - **Arkivenhet**
     - 
     - 
     - *journalpost, arkivnotat*
   * - **Kilde**
     - 
     - 
     - Registreres automatisk av funksjonalitet knyttet til arbeidsflyt
   * - **Arv**
     - 
     - 
     - Nei
   * - **Betingelser**
     - 
     - 
     - Anbefalte verdier:

       - "Godkjent"

       - "Ikke godkjent"

       - "Sendt tilbake til saksbehandler med kommentarer"
   * - **Kommentarer**
     - 
     - 
     - 

.. list-table::
   :widths: 4 9 6 53

   * - **Nr**
     - **M664**
     - **Navn**
     - **flytMerknad**
   * - **Definisjon**
     - 
     - 
     - Merknad eller kommentar til et dokument som er sendt på flyt
   * - **Arkivenhet**
     - 
     - 
     - *journalpost, arkivnotat*
   * - **Kilde**
     - 
     - 
     - Registreres manuelt
   * - **Arv**
     - 
     - 
     - Nei
   * - **Betingelser**
     - 
     - 
     - 
   * - **Kommentarer**
     - 
     - 
     - 

.. list-table::
   :widths: 4 9 6 53

   * - **Nr**
     - **M665**
     - **Navn**
     - **flytFra**
   * - **Definisjon**
     - 
     - 
     - Person som har sendt et dokument på flyt
   * - **Arkivenhet**
     - 
     - 
     - *journalpost, arkivnotat*
   * - **Kilde**
     - 
     - 
     - Registreres automatisk av funksjonalitet knyttet til arbeidsflyt
   * - **Arv**
     - 
     - 
     - Nei
   * - **Betingelser**
     - 
     - 
     - Obligatorisk dersom dokumentet har blitt sendt på flyt. Skal ikke
       kunne endres.
   * - **Kommentarer**
     - 
     - 
     - 

Logging av endringer
--------------------

.. list-table::
   :widths: 4 9 6 53

   * - **Nr**
     - **M680**
     - **Navn**
     - **referanseArkivenhet**
   * - **Definisjon**
     - 
     - 
     - Referanse til arkivenheten (systemID) som inneholder
       metadata­elementet som ble endret
   * - **Arkivenhet**
     - 
     - 
     - Filen *endringslogg.xml*
   * - **Kilde**
     - 
     - 
     - Registreres automatisk ved endring av metadata
   * - **Arv**
     - 
     - 
     - Nei
   * - **Betingelser**
     - 
     - 
     - 
   * - **Kommentarer**
     - 
     - 
     - 

.. list-table::
   :widths: 4 9 6 53

   * - **Nr**
     - **M681**
     - **Navn**
     - **referanseMetadata**
   * - **Definisjon**
     - 
     - 
     - Navnet på metadataelementet som ble endret
   * - **Arkivenhet**
     - 
     - 
     - Filen *endringslogg.xml*
   * - **Kilde**
     - 
     - 
     - Registreres automatisk ved endring av metadata
   * - **Arv**
     - 
     - 
     - 
   * - **Betingelser**
     - 
     - 
     - 
   * - **Kommentarer**
     - 
     - 
     - 

.. list-table::
   :widths: 4 9 6 53

   * - **Nr**
     - **M682**
     - **Navn**
     - **endretDato**
   * - **Definisjon**
     - 
     - 
     - Dato og klokkeslett når et metadataelement ble endret
   * - **Arkivenhet**
     - 
     - 
     - Filen *endringslogg.xml*
   * - **Kilde**
     - 
     - 
     - Registreres automatisk ved endring av metadata
   * - **Arv**
     - 
     - 
     - 
   * - **Betingelser**
     - 
     - 
     - 
   * - **Kommentarer**
     - 
     - 
     - 

.. list-table::
   :widths: 4 9 6 53

   * - **Nr**
     - **M683**
     - **Navn**
     - **endretAv**
   * - **Definisjon**
     - 
     - 
     - Navn på person eller system som foretok en endring av metadata
   * - **Arkivenhet**
     - 
     - 
     - Filen *endringslogg.xml*
   * - **Kilde**
     - 
     - 
     - Registreres automatisk ved endring av metadata
   * - **Arv**
     - 
     - 
     - 
   * - **Betingelser**
     - 
     - 
     - 
   * - **Kommentarer**
     - 
     - 
     - 

.. list-table::
   :widths: 4 9 6 53

   * - **Nr**
     - **M684**
     - **Navn**
     - **tidligereVerdi**
   * - **Definisjon**
     - 
     - 
     - Innholdet i metadataelementet før det ble endret
   * - **Arkivenhet**
     - 
     - 
     - Filen *endringslogg.xml*
   * - **Kilde**
     - 
     - 
     - Registreres automatisk ved endring av metadata
   * - **Arv**
     - 
     - 
     - 
   * - **Betingelser**
     - 
     - 
     - 
   * - **Kommentarer**
     - 
     - 
     - 

.. list-table::
   :widths: 4 9 6 53

   * - **Nr**
     - **M685**
     - **Navn**
     - **nyVerdi**
   * - **Definisjon**
     - 
     - 
     - Det nye innholdet i metadataelementet
   * - **Arkivenhet**
     - 
     - 
     - Filen endringslogg.xml
   * - **Kilde**
     - 
     - 
     - Registreres automatisk ved endring av metadata
   * - **Arv**
     - 
     - 
     - 
   * - **Betingelser**
     - 
     - 
     - 
   * - **Kommentarer**
     - 
     - 
     - 

Tekniske metadata

.. list-table::
   :widths: 4 9 6 53

   * - **Nr**
     - **M700**
     - **Navn**
     - **variantformat**
   * - **Definisjon**
     - 
     - 
     - Angivelse av hvilken variant et dokument forekommer i
   * - **Arkivenhet**
     - 
     - 
     - *dokumentobjekt*
   * - **Kilde**
     - 
     - 
     - Registreres automatisk når dokumentet arkiveres
   * - **Arv**
     - 
     - 
     - Nei
   * - **Betingelser**
     - 
     - 
     - Obligatoriske verdier:

       - "Produksjonsformat"

       - "Arkivformat"

       - "Dokument hvor deler av innholdet er skjermet"

       Kan ikke endres
   * - **Kommentarer**
     - 
     - 
     - 

.. list-table::
   :widths: 4 9 6 53

   * - **Nr**
     - **M701**
     - **Navn**
     - **format**
   * - **Definisjon**
     - 
     - 
     - Dokumentets filformat
   * - **Arkivenhet**
     - 
     - 
     - *dokumentobjekt*
   * - **Kilde**
     - 
     - 
     - Registreres automatisk når dokumentet arkiveres
   * - **Arv**
     - 
     - 
     - Nei
   * - **Betingelser**
     - 
     - 
     - Kan ikke endres
   * - **Kommentarer**
     - 
     - 
     - Se M716 mimeType

.. list-table::
   :widths: 4 9 6 53

   * - **Nr**
     - **M702**
     - **Navn**
     - **formatDetaljer**
   * - **Definisjon**
     - 
     - 
     - Nærmere spesifikasjon av dokuments format, f.eks. informasjon om
       komprimering
   * - **Arkivenhet**
     - 
     - 
     - *dokumentobjekt*
   * - **Kilde**
     - 
     - 
     - 
   * - **Arv**
     - 
     - 
     - Nei
   * - **Betingelser**
     - 
     - 
     - Kan ikke endres
   * - **Kommentarer**
     - 
     - 
     - 

.. list-table::
   :widths: 4 9 6 53

   * - **Nr**
     - **M705**
     - **Navn**
     - **sjekksum**
   * - **Definisjon**
     - 
     - 
     - En verdi som beregnes ut fra innholdet i dokumentet, og som
       dermed gir integritetssikring til dokumentets innhold
   * - **Arkivenhet**
     - 
     - 
     - *dokumentobjekt*
   * - **Kilde**
     - 
     - 
     - Påføres automatisk i forbindelse med eksport for avlevering
   * - **Arv**
     - 
     - 
     - Nei
   * - **Betingelser**
     - 
     - 
     - Kan ikke endres. Sjekksummen skal være heksadesimal uten noen
       formatteringstegn.
   * - **Kommentarer**
     - 
     - 
     - 

.. list-table::
   :widths: 4 9 6 53

   * - **Nr**
     - **M706**
     - **Navn**
     - **sjekksumAlgoritme**
   * - **Definisjon**
     - 
     - 
     - Algoritmen som er brukt for å beregne sjekksummen
   * - **Arkivenhet**
     - 
     - 
     - *dokumentobjekt*
   * - **Kilde**
     - 
     - 
     - Registreres automatisk i forbindelse med eksport for avlevering
   * - **Arv**
     - 
     - 
     - Nei
   * - **Betingelser**
     - 
     - 
     - Kan ikke endres. Algoritmen som skal brukes inntil videre er
       SHA-256.
   * - **Kommentarer**
     - 
     - 
     - 

.. list-table::
   :widths: 4 9 6 53

   * - **Nr**
     - **M707**
     - **Navn**
     - **filstoerrelse**
   * - **Definisjon**
     - 
     - 
     - Størrelsen på fila i antall bytes oppgitt med desimaltall
   * - **Arkivenhet**
     - 
     - 
     - *dokumentobjekt*
   * - **Kilde**
     - 
     - 
     - Registreres automatisk i forbindelse med eksport for avlevering
   * - **Arv**
     - 
     - 
     - Nei
   * - **Betingelser**
     - 
     - 
     - Kan ikke endres
   * - **Kommentarer**
     - 
     - 
     - 

.. list-table::
   :widths: 4 9 6 53

   * - **Nr**
     - **M711**
     - **Navn**
     - **virksomhetsspesifikkeMetadata**
   * - **Definisjon**
     - 
     - 
     - Et overordnet metadataelement som kan inneholde egendefinerte
       metadata. Disse metadataene må da være spesifisert i et eller
       flere XML-skjema.
   * - **Arkivenhet**
     - 
     - 
     - *mappe*, *registrering, dokumentbeskrivelse, part*
   * - **Kilde**
     - 
     - 
     - 
   * - **Arv**
     - 
     - 
     - 
   * - **Betingelser**
     - 
     - 
     - 
   * - **Kommentarer**
     - 
     - 
     - 

.. list-table::
   :widths: 4 9 6 53

   * - **Nr**
     - **M712**
     - **Navn**
     - **konvertertFraFormat**
   * - **Definisjon**
     - 
     - 
     - Formatet dokumentet hadde før det ble konvertert
   * - **Arkivenhet**
     - 
     - 
     - *dokumentobjekt*
   * - **Kilde**
     - 
     - 
     - Registreres automatisk ved konvertering
   * - **Arv**
     - 
     - 
     - Nei
   * - **Betingelser**
     - 
     - 
     - Kan ikke endres
   * - **Kommentarer**
     - 
     - 
     - Dette vil vanligvis være produksjonsformatet, men kan også være
       et annet arkivformat.

.. list-table::
   :widths: 4 9 6 53

   * - **Nr**
     - **M713**
     - **Navn**
     - **konvertertTilFormat**
   * - **Definisjon**
     - 
     - 
     - Formatet dokumentet fikk etter konvertering
   * - **Arkivenhet**
     - 
     - 
     - *dokumentobjekt*
   * - **Kilde**
     - 
     - 
     - Registreres automatisk ved konvertering
   * - **Arv**
     - 
     - 
     - Nei
   * - **Betingelser**
     - 
     - 
     - Kan ikke endres
   * - **Kommentarer**
     - 
     - 
     - Faste verdier bestemmes senere

.. list-table::
   :widths: 4 9 6 53

   * - **Nr**
     - **M714**
     - **Navn**
     - **konverteringsverktoey**
   * - **Definisjon**
     - 
     - 
     - Navn på det IT-verktøyet som ble brukt til å foreta
       konverteringen
   * - **Arkivenhet**
     - 
     - 
     - *dokumentobjekt*
   * - **Kilde**
     - 
     - 
     - 
   * - **Arv**
     - 
     - 
     - Nei
   * - **Betingelser**
     - 
     - 
     - 
   * - **Kommentarer**
     - 
     - 
     - 

.. list-table::
   :widths: 4 9 6 53

   * - **Nr**
     - **M715**
     - **Navn**
     - **konverteringskommentar**
   * - **Definisjon**
     - 
     - 
     - Kommentarer til konverteringen
   * - **Arkivenhet**
     - 
     - 
     - *dokumentobjekt*
   * - **Kilde**
     - 
     - 
     - 
   * - **Arv**
     - 
     - 
     - Nei
   * - **Betingelser**
     - 
     - 
     - 
   * - **Kommentarer**
     - 
     - 
     - 

.. list-table::
   :widths: 4 9 6 53

   * - **Nr**
     - **M716**
     - **Navn**
     - **mimeType**
   * - **Definisjon**
     - 
     - 
     - Dokumentets MIME-type
   * - **Arkivenhet/objekt**
     - 
     - 
     - dokumentobjekt
   * - **Kilde**
     - 
     - 
     - Registreres automatisk når et dokument overføres til arkivet
       eller settes av arkivklient
   * - **Arv**
     - 
     - 
     - Nei
   * - **Betingelser**
     - 
     - 
     - Kan ikke endres
   * - **Kommentarer**
     - 
     - 
     - MIME-type for bruk når fil overføres via for eksempel HTTP og
       SMTP. MIME-typer er definert i IETF RFC 2046 og en katalog over
       offisielle verdier vedlikeholdes av Internet Assigned Numbers
       Authority (IANA). Merk at en PRONOM-kode kan ha flere kjente
       MIME-typer og en MIME-type kan være koblet til flere
       PRONOM-koder.

.. list-table::
   :widths: 4 9 6 53

   * - **Nr**
     - **M717**
     - **Navn**
     - **konvertertFraSjekksum**
   * - **Definisjon**
     - 
     - 
     - En verdi som beregnes ut fra innholdet i dokumentet, og som
       dermed gir integritetssikring til dokumentets innhold
   * - **Arkivenhet/objekt**
     - 
     - 
     - konvertering
   * - **Kilde**
     - 
     - 
     - Påføres automatisk ved konvertering.
   * - **Arv**
     - 
     - 
     - Nei
   * - **Betingelser**
     - 
     - 
     - Kan ikke endres. Sjekksummen skal være heksadesimal uten noen
       formatteringstegn.
   * - **Kommentarer**
     - 
     - 
     - Bruker samme verdier som M705 sjekksum.

.. list-table::
   :widths: 4 9 6 53

   * - **Nr**
     - **M718**
     - **Navn**
     - **konvertertFraSjekksumAlgoritme**
   * - **Definisjon**
     - 
     - 
     - Algoritmen som er brukt for å beregne konvertertFraSjekksum
   * - **Arkivenhet/objekt**
     - 
     - 
     - konvertering
   * - **Kilde**
     - 
     - 
     - Registreres automatisk i forbindelse ved konvertering
   * - **Arv**
     - 
     - 
     - Nei
   * - **Betingelser**
     - 
     - 
     - Kan ikke endres. Kopi av algoritmen til dokumentobjekt for
       kildefil ved konvertering.
   * - **Kommentarer**
     - 
     - 
     - Bruker samme verdier som M706 sjekksumAlgoritme.

.. list-table::
   :widths: 4 9 6 53

   * - **Nr**
     - **M719**
     - **Navn**
     - **konvertertTilSjekksum**
   * - **Definisjon**
     - 
     - 
     - En verdi som beregnes ut fra innholdet i dokumentet, og som
       dermed gir integritetssikring til dokumentets innhold
   * - **Arkivenhet/objekt**
     - 
     - 
     - konvertering
   * - **Kilde**
     - 
     - 
     - Påføres automatisk ved konvertering.
   * - **Arv**
     - 
     - 
     - Nei
   * - **Betingelser**
     - 
     - 
     - Kan ikke endres. Sjekksummen skal være heksadesimal uten noen
       formatteringstegn.
   * - **Kommentarer**
     - 
     - 
     - Bruker samme verdier som M705 sjekksum.
   * - 
     - 
     - 
     - 
   * - **Nr**
     - **M720**
     - **Navn**
     - **konvertertTilSjekksumAlgoritme**
   * - **Definisjon**
     - 
     - 
     - Algoritmen som er brukt for å beregne konvertertTilSjekksum
   * - **Arkivenhet/objekt**
     - 
     - 
     - konvertering
   * - **Kilde**
     - 
     - 
     - Registreres automatisk i forbindelse med konvertering.
   * - **Arv**
     - 
     - 
     - Nei
   * - **Betingelser**
     - 
     - 
     - Kan ikke endres. Kopi av algoritmen til dokumentobjekt for målfil
       ved konvertering.
   * - **Kommentarer**
     - 
     - 
     - Bruker samme verdier som M706 sjekksumAlgoritme.
