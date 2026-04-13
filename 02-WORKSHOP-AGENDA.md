# Workshop Agenda (120 minuten)

## 0-10 min: Kickoff
- Context: waarom deze architectuur.
- Doel en Definition of Done.
- Team setup: duo's van 2.
- Uitleg fasevolgorde op basis van kolommen 1 t/m 6 (fase 1/blauw eerst).

## 10-25 min: Basis opzetten
- Repo structuur laten genereren.
- Basis solution en 5 service projecten aanmaken.
- Docker compose skeleton aanmaken.
- OneDrive XML-voorbeelden inladen als testinput.

## 25-60 min: Pipeline bouwen
- Event -> Processor (fase 2) -> Validator -> Processor (fase 4) -> Nack -> Output.
- ACK en NACK paden implementeren.
- Correlation id end-to-end.

## 60-85 min: Tests en kwaliteit
- Contract-tests toevoegen.
- Minimaal 1 succesvolle en 1 failing flow testen.
- Logging standaardiseren + foutcodes uit business-service baseline.

## 85-105 min: Scripts en afronding
- Smoke-test script maken.
- Docker compose runbook opleveren.
- Config via environment variables.

## 105-120 min: Demo + retro
- Iedere groep 3 minuten demo.
- Wat werkte met AI prompts, wat niet.
- Lessons learned vastleggen.
