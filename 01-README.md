# ENGIE AI Rebuild Workshop (2 uur)

Doel: deelnemers bouwen met AI-assistentie een mini-versie van het ENGIE microservices project na.

## Voor wie
- ICT-professionals met basiskennis van programmeren, API's en AI tooling.
- Ervaring met C#/.NET en Docker is handig maar niet verplicht.

## Leerdoelen
- Van requirement naar werkende microservices met AI.
- Effectieve promptstrategie toepassen voor architectuur, code, tests en troubleshooting.
- Contract-testen en observability meenemen vanaf dag 1.
- Deploy-ready artefacten opleveren (lokaal, en optioneel OpenShift-ready manifests).

## Eindresultaat (na 2 uur)
- Werkende pipeline met 5 aparte services die met elkaar communiceren.
- Minimaal 1 ACK pad en 1 NACK pad.
- Contract-tests groen.
- Logs met correlation id.
- Docker compose lokaal startbaar.

## Workshop structuur
- Zie 02-WORKSHOP-AGENDA.md
- Zie 03-STAPPENPLAN.md (dit is het stap-voor-stap bouwdocument)
- Zie 04-REFERENTIES.md
- Zie 05-PROMPT-PACK.md
- Zie 06-FACILITATOR-RUNBOOK.md

## Leesvolgorde voor deelnemers
1. 01-README.md
2. 02-WORKSHOP-AGENDA.md
3. 03-STAPPENPLAN.md
4. 04-REFERENTIES.md
5. 05-PROMPT-PACK.md
6. assets/ (alle voorbeelden en scripts)
7. 06-FACILITATOR-RUNBOOK.md (alleen voor trainer)

## Wat deelnemers opleveren
- Een eigen repo met:
  - src/ voor services
  - tests/ voor contract tests
  - scripts/ voor test/smoke scripts
  - docker-compose.yml
  - README met runbook

## Referentie-inputs uit bronproject
- Architectuur visual: `assets/screenshot-2026-kickoff.png`
- OneDrive voorbeeldberichten: `assets/onedrive-samples/*.xml`
- JSON starterinput: `assets/test-envelope.json`
- JSON verwacht antwoord: `assets/test-response.json`
- Smoke script: `assets/smoke-test.ps1`
- Fase/kolom/service mapping en foutcodes: `04-REFERENTIES.md`

## Start in 3 minuten
1. Open deze map in VS Code.
2. Lees 03-STAPPENPLAN.md en volg het stappenplan van boven naar beneden.
3. Laat AI een eerste solution scaffold genereren op basis van 05-PROMPT-PACK.md.

## Waar staan run en logging stappen?
- Applicatie starten: zie 03-STAPPENPLAN.md bij "Stap 9A - Applicatie echt draaien".
- Logbestanden maken en live bekijken: zie 03-STAPPENPLAN.md bij "Stap 9B - Logbestanden maken en bekijken".
- Prompt voor overzichtelijke code + logging: zie 05-PROMPT-PACK.md bij "Prompt 9 - Overzichtelijke code en logging".

## Nieuwe GitHub repo maken (host instructie)
```powershell
git init
git add .
git commit -m "chore: init workshop"
# Maak nu handmatig een lege repo op GitHub, bv engie-ai-rebuild-workshop
git remote add origin https://github.com/<org-of-user>/engie-ai-rebuild-workshop.git
git branch -M main
git push -u origin main
```

## Verwachte stack
- .NET 10 Web API
- xUnit contract tests
- Docker compose
- PowerShell scripts voor smoke tests

## Verplichte workshoparchitectuur
- 5 services: EventHandler, MessageProcessor, MessageValidator, NackHandler, OutputHandler.
- 6 kolommen in de flow:
  - kolom 1 = EventHandler
  - kolom 2 = MessageProcessor fase 2
  - kolom 3 = MessageValidator
  - kolom 4 = MessageProcessor fase 4
  - kolom 5 = NackHandler
  - kolom 6 = OutputHandler
- Volgorde is strikt links-naar-rechts; fase 1 (blauw in de kickoff visual) altijd eerst.

## Workshopregel: AI-first
- Deelnemers mogen AI gebruiken voor 90% van de code.
- Mens blijft verantwoordelijk voor validatie, keuzes en review.
- Iedere werkronde eindigt met run/test bewijs.
