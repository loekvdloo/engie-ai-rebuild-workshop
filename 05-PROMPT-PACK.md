# Prompt Pack

Gebruik deze prompts direct in je AI tool.

## Prompt 1 - Architectuur
"Maak een .NET 10 microservices scaffold met 5 services (EventHandler, MessageProcessor, MessageValidator, NackHandler, OutputHandler), shared contracts, en testprojecten. Gebruik heldere mapstructuur en Docker compose. Geef daarna exact welke files je hebt gemaakt."

## Prompt 2 - EventHandler endpoint
"Implementeer POST /api/messages in EventHandler. Voeg correlation id support toe. Forward payload naar MessageProcessor en retourneer een uniforme response met status, responseType en errorCodes."

## Prompt 3 - Validator rules
"Implementeer validatieregels in MessageValidator: required fields, ean format check, start/end datetime check. Retourneer lijst met foutcodes en descriptions."

## Prompt 3b - Fasevolgorde en kolommen
"Implementeer de pipeline exact in deze volgorde: kolom 1 EventHandler, kolom 2 MessageProcessor fase2, kolom 3 MessageValidator, kolom 4 MessageProcessor fase4, kolom 5 NackHandler, kolom 6 OutputHandler. Zorg dat fase 1 altijd als eerste draait."

## Prompt 4 - Contract tests
"Genereer xUnit contract tests voor happy path en invalid path. Gebruik WebApplicationFactory of API-level tests. Zorg dat tests draaien zonder externe dependencies."

## Prompt 4b - Fault code catalog
"Gebruik 04-REFERENTIES.md als baseline en implementeer minimaal de codes 676, 686, 755, 758, 760, 772, 773, 774 in de NACK response met code + description."

## Prompt 5 - Observability
"Voeg structured logging toe met correlationId, messageId, status, errorCodes. Houd logging compact en bruikbaar voor troubleshooting."

## Prompt 6 - Ops scripts
"Maak scripts/smoke-test.ps1 dat een test-envelope post en response plus correlation id toont. Voeg duidelijke foutenafhandeling toe."

## Prompt 7 - Refactor
"Zoek duplicatie in Program.cs en controllers. Maak een shared common project voor runtime settings, step delay helper en host defaults. Pas alle services aan en houd gedrag gelijk."

## Prompt 8 - Explain and verify
"Leg uit welke aannames je hebt gemaakt, welke files aangepast zijn, en geef 5 verificatiecommando's om build/test/run te valideren."

## Prompt 9 - Overzichtelijke code en logging
"Refactor de gegenereerde code zodat deze overzichtelijk en onderhoudbaar is. Gebruik per service vaste mappen (Controllers, Services, Models), korte methodes, duidelijke namen en zo min mogelijk duplicatie. Voeg per service file logging toe naar logs/<service>.log met minimaal timestamp, serviceName, correlationId, status en errorCodes. Laat daarna exact zien welke bestanden je hebt aangepast en waarom."

## Prompt hygiene checklist
- Vraag AI om kleine, controleerbare stappen.
- Laat AI altijd build/test commando's geven.
- Laat AI alleen bestaande package versions gebruiken.
- Vraag AI om backwards compatible refactors.
- Vraag AI om expliciet te melden hoe je de app start en hoe je logs live bekijkt.
