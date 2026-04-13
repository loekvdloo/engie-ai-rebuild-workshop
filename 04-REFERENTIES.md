# Referenties

Dit document bundelt de belangrijkste inhoud uit het bronproject, zodat deelnemers minder hoeven te zoeken.

## Fases, kolommen en services

### Verplichte volgorde
1. Fase 1 eerst (blauw in de kickoff visual) -> kolom 1.
2. Daarna strikt links-naar-rechts: 1 -> 2 -> 3 -> 4 -> 5 -> 6.
3. Geen stap uit een latere kolom uitvoeren voordat de vorige kolom klaar is.

### Kolom naar service mapping
- Kolom 1: Event Handler
- Kolom 2: Message Processor (fase 2)
- Kolom 3: Message Validator
- Kolom 4: Message Processor (fase 4)
- Kolom 5: Nack Handler
- Kolom 6: Output Handler

### Waarom 5 services bij 6 kolommen
Er draaien 5 aparte services die met elkaar communiceren, omdat Message Processor zowel kolom 2 als kolom 4 uitvoert.

### Stapverdeling
- Kolom 1: 1A-1F
- Kolom 2: 2A-2E
- Kolom 3: 3A-3G
- Kolom 4: 4A-4E
- Kolom 5: 5A-5D
- Kolom 6: 6A-6B

## Fault codes baseline

### XML / technisch
- 650: Ongeldig XML-formaat
- 651: XML kan niet geparst worden
- 652: Vereist XML-element ontbreekt
- 653: Ongelijkmatige naamruimte in XML

### Berichttype
- 654: Onbekend berichttype
- 655: Niet-ondersteund berichttype
- 656: Berichttype kan niet bepaald worden

### Veldvalidatie
- 676: Vereist veld ontbreekt
- 677: Ongeldig veldformaat
- 678: Veld buiten bereik
- 679: Ongeldig datumformaat
- 680: Ongeldig numeriek formaat

### Business rules
- 683: Ongeldige combinatie herkomstaanduiding, validatiestatus en herstelmethode
- 686: Ongeldige EAN-code
- 687: Ongeldige leverancierscode
- 688: Onbekende markt/segment
- 689: Ongeldig contract-ID

### Register
- 700: BRP-register niet beschikbaar
- 701: Gegevens niet gevonden in BRP
- 702: BRP-register verouderd

### Sequence / ordering
- 754: Ongeldige bericht-sequence
- 755: Dubbele bericht-ID gedetecteerd
- 756: Volgorde van velden onjuist

### Tijdsvenster
- 758: Bericht buiten geldige periode
- 759: Bericht te oud
- 760: Bericht in toekomst

### Hoeveelheid
- 772: Negatieve hoeveelheid niet toegestaan
- 773: Hoeveelheid overschrijdt limiet
- 774: Hoeveelheid nul niet toegestaan
- 775: Hoeveelheid ongeldig formaat

### Configuratie
- 780: Verwerking niet geconfigureerd
- 781: Verwerking geblokkeerd
- 782: Configuratie niet geladen

### Generiek
- 999: Onbekende fout bij verwerking

## Minimum voor de workshop
- Implementeer minimaal 8 codes end-to-end: 676, 686, 755, 758, 760, 772, 773, 774.
- Zorg dat NACK responses code + beschrijving bevatten.
- Laat logs stapcodes tonen zoals 3B, 4C en 6A.
