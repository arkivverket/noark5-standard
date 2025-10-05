Tips til oppdatering av teksten
###############################

Dokumentet vedlikeholdes i RST-format.

Spesifikasjonsteksten ligger i kapitler/-katalogen. Figurer og bilder
ligger i kapilter/media/-katalogen.

For å bygge en en nettside med
`Sphinx <https://www.sphinx-doc.org/en/master/sphinx-nettside>`__ trengs
GNU make og Python 3 med pakkene sphinx og furo. Med disse verktøyene
installert sjekker en ut kildekoden fra Git og kjører ``make`` for å
lage spesifikasjon.pdf.

De fire første nivåene av overskrifter bruker '=', '-', '~' og '^'
(standard for Pandoc).

Eksempel:

Kapittel
========

Undernivå 1
-----------

Undernivå 2
~~~~~~~~~~~

Undernivå 3
^^^^^^^^^^^

For tabeller foretrekker vi '.. list-table::'-notasjonen, som gjør det
enklere å styre kolonnebredde fra RST enn alternativene vi har funnet så
langt.

En slik tabell ser for eksempel slik ut:

.. list-table:: **Funksjonelle krav til arkiv**
   :widths: 1 8 1 4
   :header-rows: 1

 * - Krav nr.
   - Funksjonelle krav til *arkiv*
   - Type
   - Merknad
 * - 2.3.1
   - Dersom *arkiv* er registrert som «avsluttet», skal det ikke være
     mulig å legge til flere underliggende *arkivdeler*.
   - B
   - Obligatorisk dersom arkivstatus brukes.
