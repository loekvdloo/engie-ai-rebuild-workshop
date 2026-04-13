# Bouwdocument - Stap Voor Stap

Dit is het enige document dat deelnemers tijdens het bouwen nodig hebben.

## Wat je gaat maken
- Een .NET solution met 5 services.
- Een end-to-end pipeline: 1 -> 2 -> 3 -> 4 -> 5 -> 6.
- ACK en NACK gedrag met faultcodes.
- Contract-tests en een smoke-test script.

## Voor je start
1. Lees 04-REFERENTIES.md voor de fase- en foutcode-afspraken.
2. Houd 05-PROMPT-PACK.md open voor copy/paste prompts.
3. Gebruik assets/test-envelope.json en assets/test-response.json als baseline.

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
