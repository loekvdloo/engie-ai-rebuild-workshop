# Bouwdocument - Stap Voor Stap

Dit is het enige document dat deelnemers tijdens het bouwen nodig hebben.

## Start met de visual
Gebruik eerst deze screenshot als routekaart:

![Architectuur routekaart](assets/screenshot-2026-kickoff.png)

Lees de flow altijd van links naar rechts:
1. Kolom 1: EventHandler
2. Kolom 2: MessageProcessor fase 2
3. Kolom 3: MessageValidator
4. Kolom 4: MessageProcessor fase 4
5. Kolom 5: NackHandler
6. Kolom 6: OutputHandler

## Wat je gaat maken
- Een .NET solution met 5 services.
- Een end-to-end pipeline: 1 -> 2 -> 3 -> 4 -> 5 -> 6.
- ACK en NACK gedrag met faultcodes.
- Contract-tests en een smoke-test script.

## Voor je start
1. Lees 04-REFERENTIES.md voor de fase- en foutcode-afspraken.
2. Houd 05-PROMPT-PACK.md open voor copy/paste prompts.
3. Gebruik assets/test-envelope.json en assets/test-response.json als baseline.

## Stapkaart: wat doet elke stap
| Stap | Doel | Resultaat |
|---|---|---|
| 1 | Basis neerzetten | Solution + 5 services + 2 testprojecten builden |
| 2 | Eén contracttaal maken | Gedeelde request/response modellen voor alle services |
| 3 | Intakepunt bouwen | EventHandler ontvangt bericht en start de flow |
| 4 | Voorbewerking doen | Processor fase 2 verrijkt en routeert naar validator |
| 5 | Regels afdwingen | Validator bepaalt geldigheid en faultcodes |
| 6 | Beslissen ACK/NACK | Processor fase 4 kiest succesvolle of foutroute |
| 7 | Fouten standaardiseren | NackHandler maakt consistente error response |
| 8 | Eindantwoord teruggeven | OutputHandler finaliseert uniforme API response |
| 9 | Alles samen draaien | docker-compose start de complete keten |
| 10 | Gedrag bewijzen | Contracttests dekken happy/invalid pad |
| 11 | E2E snel checken | Smoke script verifieert runtime flow |
| 12 | Oplevering valideren | Checklist bevestigt Definition of Done |

## Snelle vertaling van visual naar bouwtaken
- Blok 1-2: maak solution, services en shared contracts.
- Blok 3-4: bouw intake endpoint en processor fase 2.
- Blok 5-6: implementeer validaties en faultcodes.
- Blok 7-8: bouw ACK/NACK beslislogica en output.
- Blok 9-10: voeg compose, tests en smoke-check toe.

## Stap 1 - Solution en projecten
Wat maken:
- Een solution met deze services: EventHandler, MessageProcessor, MessageValidator, NackHandler, OutputHandler.
- Twee testprojecten voor contracttests.

Bestanden die je minimaal ziet:
- src/<ServiceNaam>/<ServiceNaam>.csproj (5x)
- tests/<TestProject>/<TestProject>.csproj (2x)
- README.md

Klaar als:
- `dotnet build` zonder fouten draait.

## Stap 2 - Shared contracts en modellen
Wat maken:
- Shared contractmodellen voor request/response.
- Standaard response met minimaal: status, responseType, errorCodes, correlationId.

Bestanden die je minimaal ziet:
- src/<CommonOfContractsProject>/...

Klaar als:
- Alle services dezelfde contracttypes gebruiken.

## Stap 3 - EventHandler (kolom 1)
Wat maken:
- `POST /api/messages` endpoint.
- Correlation id aanmaken/overnemen en doorgeven.
- Forward naar MessageProcessor fase 2.

Klaar als:
- Endpoint accepteert payload en zet flow naar de volgende service.

## Stap 4 - MessageProcessor fase 2 (kolom 2)
Wat maken:
- Processorlogica voor intake/verrijking richting validator.

Klaar als:
- Processor fase 2 roept MessageValidator aan met juiste data.

## Stap 5 - MessageValidator (kolom 3)
Wat maken:
- Validaties op required fields, EAN, datum/tijd en basis businessregels.
- Faultcode-bepaling volgens 04-REFERENTIES.md.

Klaar als:
- Validator levert een duidelijk validation result met foutcodes terug.

## Stap 6 - MessageProcessor fase 4 (kolom 4)
Wat maken:
- Beslislogica ACK/NACK op basis van validatieresultaat.
- Opbouw van uniforme response structuur.

Klaar als:
- Geldige input geeft ACK route, ongeldige input geeft NACK route.

## Stap 7 - NackHandler (kolom 5)
Wat maken:
- NACK formattering met lijst errorCodes (code + description).

Verplicht minimaal deze codes:
- 676, 686, 755, 758, 760, 772, 773, 774

Klaar als:
- NACK response bevat consistente foutstructuur.

## Stap 8 - OutputHandler (kolom 6)
Wat maken:
- Laatste outputstap die response finaliseert en teruggeeft.

Klaar als:
- API geeft altijd een uniforme eindresponse terug.

## Stap 9 - Docker compose en configuratie
Wat maken:
- docker-compose.yml met alle services.
- Environment variabelen voor urls, ports, delays en feature flags.

Klaar als:
- `docker-compose up` start alle services zonder crash.

## Stap 9A - Applicatie echt draaien
Voer deze run-volgorde uit:
1. `dotnet build`
2. `dotnet test`
3. `docker-compose up --build`

Check tijdens run:
- Alle services blijven draaien (geen crash-loop).
- EventHandler endpoint is bereikbaar op de gekozen poort.
- Een POST naar /api/messages geeft een response terug.

Klaar als:
- Je minimaal 1 succesvolle request end-to-end hebt uitgevoerd.

## Stap 9B - Logbestanden maken en bekijken
Wat maken:
- Een map `logs/` in je eigen project.
- Per service een logbestand, bijvoorbeeld:
- logs/event-handler.log
- logs/message-processor.log
- logs/message-validator.log
- logs/nack-handler.log
- logs/output-handler.log

Wat moet in elke logregel staan:
- timestamp
- serviceName
- correlationId
- status
- errorCodes (indien aanwezig)

Snel bekijken tijdens run (PowerShell):
1. `Get-Content .\logs\event-handler.log -Wait`
2. `Get-Content .\logs\message-validator.log -Wait`

Klaar als:
- Je voor 1 request dezelfde correlationId in meerdere service-logs terugziet.

## Stap 10 - Tests
Wat maken:
- Minimaal 2 contracttests:
- valid payload -> Delivered
- invalid payload -> Failed + errorCodes

Klaar als:
- `dotnet test` volledig groen.

## Stap 11 - Smoke script
Wat maken:
- Werkend smoke script op basis van assets/smoke-test.ps1.

Klaar als:
- Script post test-envelope en toont status + response.

## Stap 12 - Oplevercheck
Alles is klaar als onderstaande allemaal klopt:
- 5 services bestaan en draaien.
- Pipelinevolgorde is exact 1 -> 2 -> 3 -> 4 -> 5 -> 6.
- ACK en NACK werken aantoonbaar.
- Faultcodes zijn zichtbaar in NACK.
- `dotnet test` groen.
- `docker-compose up` stabiel.
- Logbestanden tonen correlationId end-to-end over meerdere services.
