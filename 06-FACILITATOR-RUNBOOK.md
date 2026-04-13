# Facilitator Runbook

## Vooraf klaarzetten (host)
- VS Code + C# extension.
- .NET SDK 10.
- Docker Desktop.
- AI tooling beschikbaar (Copilot/ChatGPT/Claude).

## Live coaching aanpak
- Laat teams eerst requirements laten samenvatten door AI.
- Daarna per sprint 1 duidelijke prompt + 1 verificatieprompt.
- Blokkeer teams die alleen genereren zonder testen.

## Veelvoorkomende problemen
1. Te grote prompts
- Oplossing: split per service en per endpoint.

2. Build errors door inconsistent models
- Oplossing: laat AI eerst shared contracts consolideren.

3. Geen reproduceerbare run
- Oplossing: verplicht smoke script + env vars + README runbook.

4. AI hallucineert libraries of endpoints
- Oplossing: laat deelnemers AI dwingen te refereren aan bestaande bestanden in repo.

## Beoordeling (snelle rubric)
- Architectuur compleet (0-5)
- Werkende flow ACK/NACK (0-5)
- Testkwaliteit (0-5)
- Promptkwaliteit en iteratie (0-5)
- Operability (logs/scripts/readme) (0-5)

Totaal: 25 punten

## Debrief vragen
- Welke prompt leverde de grootste versnelling op?
- Waar was menselijk ontwerp essentieel?
- Welke guardrails ga je in je echte team toepassen?
