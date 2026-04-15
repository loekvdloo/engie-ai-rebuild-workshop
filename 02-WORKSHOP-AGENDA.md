# Workshop Agenda (120 minuten)

## Referentiemateriaal — lees dit voor je start
Alle onderstaande bestanden staan klaar in deze map:

| Bestand | Gebruik |
|---|---|
| `04-REFERENTIES.md` | Fase/kolom/service mapping en foutcodes — gebruik dit als naslagwerk tijdens het bouwen |
| `05-PROMPT-PACK.md` | Copy-paste AI-prompts per stap |
| `assets/screenshot-2026-kickoff.png` | Architectuurplaat — routekaart voor de pipelineflow |
| `assets/test-envelope.json` | Starterinput voor je eerste API-call |
| `assets/test-response.json` | Verwacht eindantwoord als referentie |
| `assets/onedrive-samples/*.xml` | Echte berichtformaten als testpayload |
| `assets/smoke-test.ps1` | Kant-en-klaar testscript om de pipeline te verifieren |

Als je vast zit: kijk altijd eerst in `04-REFERENTIES.md` en `05-PROMPT-PACK.md`.

## 0-10 min: Kickoff
- Context: waarom deze architectuur.
- Doel en Definition of Done.
- Je werkt solo — iedereen bouwt zijn eigen versie.
- Uitleg fasevolgorde op basis van kolommen 1 t/m 6 (fase 1/blauw eerst).
- Doorloop kort de architectuurplaat: `assets/screenshot-2026-kickoff.png`.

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
- Foutcodes implementeren: minimaal 676, 686, 755, 758, 760, 772, 773, 774 — zie `04-REFERENTIES.md`.
- Logging standaardiseren: elke service schrijft naar een eigen logbestand met correlationId, status en errorCodes.

## 85-105 min: Scripts en afronding
- Smoke-test script maken.
- Docker compose runbook opleveren.
- Config via environment variables.

## 105-115 min: Optioneel — deployen naar OpenShift
Alleen als je tijd over hebt en toegang hebt tot een cluster:
- OpenShift manifests laten genereren via AI (Deployment, Service per service).
- `oc apply -f openshift/` uitvoeren in de namespace.
- Smoke-test herhalen tegen de live URL.
- Prompt hiervoor: *"Genereer OpenShift Deployment en Service manifests voor alle 5 services. Gebruik environment variables voor servicecommunicatie en stel resources en replicas in."*

## 115-120 min: Demo + retro
- Iedereen laat 3 minuten zien wat hij gebouwd heeft.
- Verplicht tonen: een NACK response met zichtbare foutcodes én een logbestand waaruit de correlationId end-to-end te lezen is.
- Wat werkte met AI prompts, wat niet.
- Lessons learned vastleggen.
