# PROJEKTA NODOŠANAS DOKUMENTS — P02 JOB MATCHER

**Mērķis:** nodot citam MI visu būtisko kontekstu par projektu, līdzšinējiem lēmumiem un pašreizējo izstrādes stāvokli, lai darbu varētu turpināt bez atkārtotas plānošanas.

**Pēdējais atjauninājums:** 2026-12-28

---

# 1. Projekta mērķis

Projekts: **P02 Job Matcher**

GitHub:
https://github.com/RodrigesQ/p02-job-matcher

GitHub Project:
https://github.com/users/RodrigesQ/projects/4

Lokālā projekta mape:

`C:\Users\rodri\OneDrive\Documents\Portfolio_2026\02-job-matcher`

Projekta galvenais mērķis ir izveidot reāli lietojamu darba sludinājumu meklēšanas un atlases lietotni, kas palīdz lietotājam atrast piemērotas vakances, salīdzināt tās ar savu CV un prasmēm un pārvaldīt pieteikšanās procesu.

**Galvenā prioritāte:** pēc iespējas ātrāk izveidot strādājošu lokālu lietotni Windows vidē, ko var demonstrēt kā portfolio projektu, piesakoties IT vakancēm.

Nākotnē iespējams:
- publiski izvietot lietotni;
- pievienot citas valstis;
- integrēt jaunus darba sludinājumu avotus;
- pievienot API;
- nepieciešamības gadījumā sadalīt sistēmu mikroservisos.

Tas viss pagaidām ir nākotnes virziens, nevis MVP prasība.

# 2. Produkta tvērums — MVP

Pirmajai versijai jānodrošina:

1. Lietotāja CV un prasmju profila saglabāšana.
2. Darba sludinājumu iegūšana no Latvijas avotiem.
3. Vakanču datu normalizēšana vienotā formātā.
4. Vakanču saglabāšana lokālā datubāzē.
5. Dublikātu identificēšana.
6. Vakanču atbilstības novērtēšana pret lietotāja profilu.
7. Atbilstības rezultāta un tā pamatojuma attēlošana.
8. Vakanču filtrēšana un apskate.
9. Pieteikumu statusu pārvaldība, piemēram, Interested, Applied, Rejected.
10. Izvēles AI funkcionalitāte ar Gemini.

AI nedrīkst būt obligāts lietotnes darbībai. Pamata funkcionalitātei jādarbojas arī bez AI API.

# 3. Tehnoloģiju izvēles

Pašreizējais saskaņotais tehnoloģiju virziens:

| Komponents | Tehnoloģija |
|---|---|
| Programmēšanas valoda | Python |
| Python versija | 3.12 |
| Lietotāja saskarne | Streamlit |
| Datubāze | SQLite |
| ORM | SQLAlchemy |
| Datu validācija | Pydantic |
| HTTP pieprasījumi | httpx |
| HTML parsēšana | BeautifulSoup, ja nepieciešams |
| AI | Google Gemini API |
| Testēšana | pytest |
| Testu pārklājums | pytest-cov |
| Linting/formatēšana | Ruff |
| CI | GitHub Actions |
| Konfigurācija | .env + python-dotenv |

Piezīme: Gemini ir lietotājam pieejamais AI pakalpojums, bet API piekļuve un norēķini jāpārbauda atsevišķi.

Lokālajā datorā ir Python 3.15.3, 3.12 un 3.11. Projektam izvēlēts Python 3.12, lai izmantotu stabilu un plaši atbalstītu ekosistēmu.

# 4. Arhitektūras principi

MVP jāveido kā **modulārs monolīts**, nevis mikroservisu sistēma.

Ieteicamais loģiskais sadalījums:

- UI — Streamlit lietotāja saskarne.
- Application — lietotnes darbību koordinēšana un servisi.
- Domain — pamatmodeļi un biznesa loģika.
- Sources — darba sludinājumu avotu adapteri.
- Matching — vakanču atbilstības aprēķins.
- AI — atsevišķs Gemini adapteris.
- Persistence — SQLAlchemy un SQLite datu glabāšana.

Svarīgākie arhitektūras principi:

1. UI nedrīkst saturēt galveno biznesa loģiku.
2. Avotu specifiskā iegūšana un parsēšana jānodala no kopējā datu modeļa.
3. Visi avoti nodod datus vienotā Vacancy formātā.
4. Nākotnes valstu un pakalpojumu integrācijām jābūt pievienojamām ar atsevišķiem adapteriem.
5. AI ir izvēles komponents, nevis obligāta atkarība.
6. Neieviest mikroservisus, Docker/Kubernetes infrastruktūru vai sarežģītu izvietošanu, kamēr tas nav nepieciešams.

Latvija ir pirmā integrācijas teritorija. Citas valstis tiks pievienotas vēlāk.

# 5. TDD un izstrādes process

Projekts jāizstrādā, izmantojot Test-Driven Development.

Katras funkcijas darba cikls:

1. RED — uzrakstīt testu, kas sākumā neiziet.
2. GREEN — ieviest minimālo kodu, kas testu izpilda.
3. REFACTOR — uzlabot kodu, saglabājot visus testus zaļus.

Testēšanas principi:

- Unit testi biznesa loģikai un modeļiem.
- Integration testi datubāzei un moduļu sadarbībai.
- Adapteru testos izmantot mock/stub, nevis reālus ārējos servisus.
- Testiem jābūt atkārtojamiem.
- Nedrīkst būt obligāta atkarība no reāliem darba sludinājumu portāliem vai Gemini API.
- Neuzstādīt patvaļīgu testu pārklājuma procentu, pirms nav jēgpilna bāzes līmeņa.

Pirmais TDD uzdevums — **Vacancy kanoniskais datu modelis** — ir pabeigts un integrēts PR #9. Nākamais funkcionālais izstrādes solis jāizvēlas no pašreizējā backlog pēc `main` sinhronizācijas un konkrētā uzdevuma RED testu izveides.

Sākotnējie testu gadījumi:
- obligātie lauki;
- neobligātie lauki;
- Latvijas un citu valstu vakances;
- trūkstoši dati;
- nederīgi dati;
- avota identifikācija un izcelsmes informācija.

# 6. GitHub un Kanban stāvoklis

Repository: `RodrigesQ/p02-job-matcher`

Project: `P02 Job Matcher - Plan`, Project #4.

GitHub Project kolonnas:

- New issues
- Icebox
- Product backlog
- Sprint Backlog
- In progress
- Review/QA
- Done

Pašlaik Kanban manuāli sakārtots un lietotājs ir apstiprinājis sekojošo izvietojumu:

| Kolonna | Uzdevumi |
|---|---|
| New issues | 0 |
| Icebox | 0 |
| Product backlog | #7 |
| Sprint Backlog | #1, #2, #3, #4, #5, #6, #8 |
| In progress | 0 |
| Review/QA | 0 |
| Done | 0 |

Visiem astoņiem uzdevumiem piešķirts lietotājs `RodrigesQ`.

Visiem septiņiem Sprint Backlog uzdevumiem piešķirts Sprint 1.

Sprint 1:
- Sākums: 2026-12-23
- Beigas: 2027-01-05
- Ilgums: 14 dienas

Sprint 2:
- Sākums: 2027-01-06
- Beigas: 2027-01-19

# 7. Esošie GitHub uzdevumi

| # | Uzdevums | Estimate | Label | Status |
|---|---|---:|---|---|
| 1 | E02-04 — Evaluate and select technology stack | 3 | architecture | Sprint 1 |
| 2 | E02-05 — Define local storage and architecture decisions | 3 | architecture | Sprint 1 |
| 3 | E04-01 — Define canonical vacancy schema | 3 | data | Sprint 1 |
| 4 | E11-01 — Define testing strategy | 2 | testing | Sprint 1 |
| 5 | E11-02 — Define unit and integration test coverage | 3 | testing | Sprint 1 |
| 6 | E12-04 — Configure automated CI checks | 2 | devops | Sprint 1 |
| 7 | E03-01 — Prioritize job sources | 2 | integration | Product backlog |
| 8 | E03-03 — Design source adapter interface | 3 | integration | Sprint 1 |

Kopējais Sprint 1 novērtējums: 19? 

**Uzmanību:** iepriekšējā GitHub konfigurācijā tika norādīts kopējais novērtējums 21 punkts. Pēc tabulas vērtību summas tas ir 21 punkts (3+3+3+2+3+2+2+3). Sprint Backlog septiņu uzdevumu summa ir 19 punkti; #7 divi punkti atrodas Product backlog.

#1 vēl nav pārvietots uz Done. Tehnoloģiju izvēle jāfiksē un jāpārbauda pirms uzdevuma aizvēršanas.

#8 adaptera interfeiss ir Sprint 1, bet tā izstrādes apjoms jāierobežo līdz minimālajam līgumam, kas vajadzīgs pirmajai integrācijai.

#7 — Latvijas darba sludinājumu avota izvēle — ir Product backlog. To nepieciešams ieplānot, pirms sākam konkrētā avota integrāciju.

# 8. Lokālā izstrādes vide un Git stāvoklis

Operētājsistēma: Windows. Shell: Windows PowerShell 5.1.

Projekta lokālā mape:

`C:\Users\rodri\OneDrive\Documents\Portfolio_2026\02-job-matcher`

Projektam izvēlēta Python 3.12 vide. Lietotāja lokālajā terminālī iepriekš redzēta aktīva virtuālā vide `(.venv)`; lokālo vides stāvokli pirms turpmākām darbībām pārbauda pats lietotājs.

**Git stāvoklis, kas pārbaudīts 2026-12-28 (šis ieraksts aizstāj novecojušos Git statusa aprakstus iepriekšējās sadaļās):**

- PR #9 (`feat/hybrid-matcher-and-nva`) ir apvienots ar `main`; `Vacancy` domēna modelis un tā unit testi ir integrēti.
- PR #10, #11 un #12 ir apvienoti ar `main`.
- Lokālais `main` tika sinhronizēts ar `origin/main` uz commit `2887901` pirms dokumentācijas integrācijas zara izveides.
- Pašreizējais dokumentācijas zars: `docs/integrate-project-documentation`.
- PR #13: https://github.com/RodrigesQ/p02-job-matcher/pull/13 — dokumentācijas integrācijas PR; sākotnējā CI pārbaude bija veiksmīga; PR vēl nav apvienots.
- PR #13 sākotnējais dokumentācijas commit: `ce38eaa`. Vēlākie labojumi tiek veikti šajā pašā PR zarā.

**Svarīgi par lokālajiem failiem:** 2026-12-27 `git status --short` uzrādīja vairākus neizsekotus lietotāja failus un mapes, tostarp `Japaerverš MD failos/`, `docs-audit-context.txt`, `docs-for-review.zip`, `docs/backlog/`, `docs/requirements/`, `scripts/` un `technology-review-input.txt`. Šis saraksts ir konkrētā brīža fiksācija, nevis garantēts pašreizējais pilnais saraksts. Šos materiālus nedrīkst dzēst, pārrakstīt, pārvietot, ignorēt, pievienot commit vai citādi mainīt bez lietotāja skaidras atļaujas. Pirms katras lokālas Git darbības atkārtoti pārbaudīt `git status --short`. Nekad neizmantot `git add .`.

# 9. Pašreizējais tehniskais progress

**Repozitorijā jau ieviests un integrēts ar `main` (PR #9):**

- Projekta Python pakotnes sākotnējā struktūra.
- Kanoniskais `Vacancy` Pydantic domēna modelis failā `src/job_matcher/domain/vacancy.py`.
- Modeļa validācija: obligātie lauki, ISO 3166-1 alpha-2 valsts kods, koda normalizēšana uz lielajiem burtiem, ne-negatīvas algas vērtības un algu diapazona loģika.
- Unit testi failā `tests/unit/test_vacancy.py`.
- Pēdējā pārbaudē: 10 testi veiksmīgi; 100% pārklājums attiecībā pret tobrīd mērīto mazo koda apjomu. Šis pārklājums neapliecina visas lietotnes vai integrāciju gatavību.
- CI konfigurācija GitHub Actions; PR #9 pārbaudē CI bija zaļš.
- Atkarību un rīku konfigurācijas faili, tostarp `requirements.txt`, `pyproject.toml` un `pytest.ini`.

**Vēl nav pierādīts kā ieviests pilnā MVP plūsmā:**

- CV faila ielāde un profila strukturēšana.
- Reāla darba sludinājumu avota adapteris un dzīvu vakanču iegūšana.
- Vakanču glabāšana un dublikātu apstrāde datubāzē.
- Hibrīdā atbilstības aprēķināšana un izskaidrojami ranžēšanas iemesli.
- Pilna Streamlit lietotāja plūsma un gala demonstrācija.

Neuzskatīt plānotu vai dokumentētu funkciju par ieviestu, kamēr to neapstiprina kods, testi un demonstrējama darbība.

# 10. Integrācijas secība un nākamie soļi

## Obligātais trīsdaļīgais darba process

Katram funkcionālam uzdevumam ir trīs posmi. **Pirmajā posmā vienlaikus pastāv divas atsevišķas darba plūsmas:** dokumentācijas zars, kura pārbaudītās izmaiņas paredzētas integrācijai `main`, un atsevišķs funkcionalitātes zars, kurā vispirms tiek sagatavoti un pārbaudīti RED testi. RED testi nekad netiek integrēti `main`.

### 1. posms — dokumentācija un atsevišķs RED izstrādes zars

**A. Dokumentācijas plūsma**
1. Pārbaudīt jaunāko attālo `main` un izveidot no tā atsevišķu dokumentācijas zaru.
2. Atjaunināt attiecīgos apstiprinātos dokumentus un pārbaudīt to savstarpējo konsekvenci.
3. Dokumentācijas zaram jāietver tikai dokumentācijas izmaiņas, nevis funkcionalitātes kods vai RED testi.
4. Izveidot atsevišķu dokumentācijas PR uz `main`, pārbaudīt diff un CI.
5. Merge veikt tikai pēc lietotāja atsevišķa apstiprinājuma un sekmīgām nepieciešamajām pārbaudēm.

**B. Funkcionalitātes plūsma**
1. Pirms dokumentācijas PR merge atsevišķi izveidot funkcionalitātes zaru no **tā paša precīzā `main` commit**, no kura izveidots dokumentācijas zars. Abus zarus var attīstīt paralēli, bet tie paliek pilnībā atsevišķi.
2. Uzrakstīt attiecīgā uzdevuma testus pirms implementācijas.
3. Izpildīt testus un apstiprināt, ka tie neizdodas paredzētā iemesla dēļ — RED.
4. RED testus iekomitēt atsevišķā commit tikai funkcionalitātes zarā.
5. RED stāvokli nedrīkst integrēt `main`; dokumentācijas un funkcionalitātes PR vienmēr ir atsevišķi.

**Obligātā sinhronizācija pirms GREEN**
1. Pēc dokumentācijas PR integrācijas iegūt jaunāko `origin/main`, atjaunot lokālo `main` un pārbaudīt, ka lokālais un attālais zars sakrīt.
2. Salīdzināt funkcionalitātes zaru ar atjaunināto `main` un apskatīt visas jaunās izmaiņas, tostarp citu līdzstrādnieku veiktās.
3. Iekļaut jaunāko `main` funkcionalitātes zarā, izmantojot situācijai piemērotu merge vai rebase. Konfliktus pārbaudīt un atrisināt apzināti.
4. Atkārtoti izpildīt RED testus un pārliecināties, ka tie joprojām neizdodas paredzētā iemesla dēļ.
5. Tikai pēc šīs pārbaudes sākt implementāciju.

### 2. posms — GREEN un REFACTOR

- Ieviest minimālo kodu, kas izpilda RED testus.
- Izpildīt attiecīgos testus un apstiprināt GREEN.
- Iekomitēt implementāciju atsevišķi no RED testiem.
- Izpildīt pilnu attiecīgo testu kopu, Ruff lint un formatēšanas pārbaudes.
- Pēc GREEN izvērtēt REFACTOR. Ja refaktorē, to iekomitēt atsevišķi un atkārtoti izpildīt pārbaudes. Ja atliek, izveidot konkrētu backlog/technical-debt ierakstu.

### 3. posms — pārskatīšana un integrācija

1. Pārskatīt pilnu PR diff, mainītos failus, commit vēsturi, testus un CI.
2. Tieši pirms merge vēlreiz iegūt jaunāko `origin/main` un salīdzināt to ar funkcionalitātes zaru. Ja `main` ir mainījies, vispirms iekļaut šīs izmaiņas funkcionalitātes zarā un atkārtot nepieciešamās pārbaudes.
3. Integrēt funkcionalitāti tikai tad, kad visi nepieciešamie testi un kvalitātes pārbaudes ir zaļas un lietotājs ir devis atsevišķu merge atļauju.
4. Pēc merge atjaunot lokālo `main`, pārbaudīt tā sakritību ar `origin/main` un apstiprināt, ka paredzētais merge commit ir lokāli pieejams.
5. Nākamo funkcionalitātes zaru veidot tikai no pārbaudīta, atjaunināta `main`.
6. Jebkura zara dzēšanai nepieciešama atsevišķa lietotāja atļauja.

### CI noteikumi RED un dokumentācijas posmā

- RED testi var izraisīt testu CI kļūmi funkcionalitātes zarā. Tā ir apzināta TDD stadija, un šo kļūmi nedrīkst slēpt vai apiet.
- Dokumentācijas vai konfigurācijas zarā, kurā vispār nav testu failu, CI drīkst skaidri izlaist pytest/coverage posmu, norādot, ka nav testu, ko izpildīt.
- Ja testu faili eksistē, tie vienmēr jāizpilda; īstas testu kļūmes nedrīkst slēpt ar `continue-on-error`, testu atspējošanu vai vājākām pārbaudēm.

## Pašreizējā GitHub integrācijas secība (2026-12-27)

1. **PR #12 — BOM labojums**: priekšnosacījums, lai `pyproject.toml` būtu parsējams uz pašreizējā `main`. PR ir atvērts un nav mergeots. Tā paša PR CI testu posms iepriekš neizdevās, jo `main` vēl nebija testu kopas un pytest/coverage nebija ko izpildīt. Savukārt PR #11 pašreizējais CI mēģinājums neizdevās tāpēc, ka tā bāzes `main` joprojām ir BOM bojāts `pyproject.toml`; žurnālā redzams `Invalid statement (at line 1, column 1)`. Tāpēc vispirms jāatrisina PR #12 un pēc tā integrācijas atkārtoti jāpārbauda PR #11. Ja pēc BOM novēršanas dokumentācijas zarā joprojām nav testu failu, CI drīkst izlaist pytest tikai ar skaidru paziņojumu; ja testu faili eksistē, tie jāizpilda un īstas kļūmes jāuzrāda.
2. **PR #11 — dokumentācija**: atvērts zars `docs/job-sources-and-mvp-scope`, kas ietver `WORKING_AGREEMENTS.md`, šo nodošanas dokumentu un MVP prasību dokumentu. Šis PR tagad ir papildināts ar trīsdaļīgo procesu un atsevišķu dokumentācijas/RED darba plūsmu; jāpārbauda CI un to drīkst integrēt tikai pēc lietotāja apstiprinājuma.
3. **PR #9 — Vacancy modelis**: atvērts zars `feat/hybrid-matcher-and-nva`; tajā ir validēts Vacancy modelis un tā testi. PR jāatjaunina pret aktuālo `main` pēc dokumentācijas integrācijas, jāpārbauda testi un CI un jāintegrē tikai pēc lietotāja apstiprinājuma.
4. Tikai pēc šo izmaiņu integrācijas un lokālā `main` sinhronizācijas veidot jaunu funkcionalitātes zaru nākamajam matching engine uzdevumam. Šajā jaunajā zarā vispirms jāizveido RED testi; implementāciju nedrīkst rakstīt pirms RED rezultāta pārbaudes.

Neviens PR nav automātiski apstiprināts merge. Neveikt merge, commit, push vai zaru dzēšanu bez atbilstošas lietotāja atļaujas. Pirms katras lokālas Git darbības atkārtoti pārbaudīt `git status --short` un neaiztikt neizsekotus lietotāja materiālus.

# 11. Darba noteikumi nākamajam MI

**Lietotājs ir vienīgais izstrādātājs.** MI ir tehniskais palīgs, kas vada procesu, izskaidro lēmumus, sagatavo komandas un pārbauda rezultātus.

1. Lietotājs pats izpilda lokālās PowerShell komandas, ja vien nav skaidri dota atļauja citādi.
2. Neapgalvot, ka lokāli faili ir izmainīti vai pārbaudīti, ja nav saņemts attiecīgais rezultāts.
3. Dot konkrētas, izpildāmas PowerShell 5.1 komandas.
4. Strādāt mazos, pārbaudāmos soļos; katram uzdevumam definēt mērķi un pieņemšanas kritērijus.
5. TDD ir obligāts: RED — GREEN — REFACTOR. Implementāciju nepiedāvāt pirms attiecīgā testa.
6. Pirms Git darbībām pārbaudīt zaru un `git status --short`. Nekad neizmantot `git add .`.
7. Neaiztikt neizsekotus lietotāja failus un materiālus bez skaidras atļaujas.
8. Neveikt commit, push, PR merge vai zaru dzēšanu bez lietotāja skaidras atļaujas attiecīgajai darbībai.
9. Dokumentācijas un funkcionalitātes darbiem vienmēr izmantot atsevišķus zarus un PR. RED testi drīkst atrasties tikai funkcionalitātes zarā, nekad `main`.
10. Pēc katras `main` integrācijas atjaunot un pārbaudīt lokālo `main`; pirms GREEN un pirms funkcionalitātes merge salīdzināt darba zaru ar jaunāko `main` un iekļaut visas jaunās izmaiņas.
11. PR pārskatīt pēc precīza diff; pārbaudīt testus, lint, formatēšanu un CI pirms merge ieteikuma.
12. Pirms kļūdu labošanas pārbaudīt faktisko kļūdas izvadi.
13. Neveikt nevajadzīgu arhitektūras pārplānošanu un neieviest mikroservisus MVP.
14. Nepieņemt, ka darba sludinājumu portāls atļauj scraping. Pārbaudīt piekļuves nosacījumus un nepieciešamās atļaujas.
15. Neizmantot maksas AI API kā obligātu lietotnes atkarību.
16. Skaidri nošķirt izpildītos darbus, pārbaudītos faktus, atvērtos jautājumus un ieteikumus.
17. Prioritāte ir strādājošs, demonstrējams portfolio produkts, nevis bezgalīga dokumentēšana.

# 12. Sākuma instrukcija nākamajam MI

Pirms turpināt, pārbaudi GitHub aktuālo stāvokli un šo dokumentu. Šī dokumenta Git statusa fiksācija ir datēta; tā neaizstāj jaunu pārbaudi.

**Nākamā darbība ir pabeigt dokumentācijas PR #11**, ievērojot 10. sadaļā noteikto secību un atsevišķi atrisinot PR #12 CI priekšnosacījumu. Pēc dokumentācijas integrācijas atjaunot lokālo `main`, sinhronizēt PR #9 zaru ar jaunāko `main` un atkārtoti pārbaudīt tā testus un CI. Matching engine jaunam uzdevumam neveidot implementāciju pirms atsevišķā funkcionalitātes zarā uzrakstīti un RED režīmā pārbaudīti testi.

Kad sākas jauna funkcija, vispirms izveido un izpildi RED testu. Saglabā visus lietotāja failus, esošos zarus un iepriekšējo darbu.

**Galvenais princips: mazāk plānošanas, vairāk strādājoša koda — bet bez TDD, Git disciplīnas un kvalitātes vārtu apiešanas.**

# 13. 2026-12-27 status and MVP source strategy

This section is a dated update. Where earlier sections describe the initial project setup or say that the source integration, code, or tests have not yet been implemented, use this section and the current repository state as the newer reference. Re-verify all status claims before the next handover.

## Current implementation checkpoint

- The open pull request #9 adds the validated `Vacancy` domain model: https://github.com/RodrigesQ/p02-job-matcher/pull/9
- The PR description reports 10 passing unit tests, Ruff checks, and formatting checks. The tests currently collected are all in `tests/unit/test_vacancy.py` and cover required/optional fields, country-code validation/normalization, and salary-range validation.
- These 10 test cases validate the vacancy domain model only. They do not demonstrate that job-source collection, CV parsing, persistence, the matching workflow, or the UI are complete.
- A 100% coverage result previously observed applies to the small measured codebase; it is not evidence of complete product or integration coverage.
- PR #9 must be reviewed, its CI verified, and merged only with the project owner's explicit approval.

## MVP user journey

The target demonstrable workflow is:

1. The user provides a CV or structured skills profile.
2. The application extracts or accepts relevant skills and experience.
3. The application obtains job vacancies from permitted Latvian sources.
4. Each source adapter maps source data into the canonical `Vacancy` model.
5. The application removes or identifies duplicates and stores normalized vacancies.
6. The matching engine ranks vacancies against the user profile and provides an understandable explanation for each result.
7. The user can inspect the original vacancy using its source link.

The MVP should prioritize this complete end-to-end workflow over adding many partially working sources or optional features.

## Job-source priorities

1. **Primary source: NVA CV and Vacancy Portal (CVVP)** — public vacancy search: https://cvvp.nva.gov.lv/#/pub/vakances/saraksts. This is the first source to investigate and implement, subject to verification of the portal's terms and permitted automated access.
2. **Candidate source: CV.lv / CV-Online** — investigate whether a documented, free read API, feed, export, or written permission for automated collection exists. Do not treat an API intended for importing vacancies into CV.lv as a public API for retrieving vacancies from it.
3. **Other source: only after access review** — CVMarket.lv and other portals must not be crawled unless their terms or written permission allow the intended automated collection and reuse. If permission is unclear or automation is prohibited, exclude the source from live collection.

No free public read API has been confirmed for CV.lv or the other candidate portals as of this update. This is an open research item, not a settled technical fact; verify with the provider before implementation.

## Source adapter and crawler requirements

- Use one isolated adapter per source; source-specific selectors, HTTP handling, and parsing must not leak into domain or matching logic.
- All adapters return validated canonical `Vacancy` objects through the same interface.
- Prefer documented APIs, feeds, or explicitly permitted data exports where available. Use HTML crawling only when the source's terms and access rules permit it.
- Before enabling a crawler, review the source terms, robots guidance, technical access restrictions, and any applicable permission requirements. A robots.txt entry alone is not legal permission.
- Do not bypass authentication, paywalls, CAPTCHAs, rate limits, or other access controls. Do not use private or undocumented endpoints where their use is not authorized.
- Apply conservative request rates, timeouts, retries with limits, and clear error handling. Identify the crawler responsibly where appropriate.
- Preserve source name, source vacancy identifier when available, original URL, and collection timestamp. Keep attribution and source provenance with each vacancy.
- Collect only fields needed for matching and display. Avoid collecting candidate personal data or unrelated page content.
- Make crawlers resilient to missing or changed fields; a source failure must not break other adapters or the application.
- Test parsers with saved, non-sensitive HTML fixtures. Unit and integration tests must not depend on live portals or network availability.

## Three-day delivery timebox

The target is a demonstrable MVP within three days, subject to the actual state of the code and source access:

- **Day 1:** review PR #9 and current implementation; verify NVA CVVP access conditions; implement and test the first permitted source adapter and canonical vacancy mapping; assess whether a second live source is feasible.
- **Day 2:** complete the CV/profile input path and hybrid matching workflow; connect collected vacancies to ranking and explanations; add focused unit and integration tests.
- **Day 3:** complete the minimum usable interface, error/empty states, end-to-end demonstration, README/run instructions, CI checks, and documentation review.

A second live portal is a stretch goal, not a reason to compromise access rules or jeopardize the end-to-end MVP. If a second source cannot be used lawfully or reliably within the timebox, demonstrate the adapter contract with clearly labelled fixture data and document the limitation. Never present fixture data as live vacancies.

## Open decisions to verify

- What automated access methods are permitted by NVA CVVP, and whether a documented feed/API is available.
- Whether CV.lv offers an authorized free retrieval mechanism or grants permission for the intended use.
- Which CV file formats are required for the first demonstrable version; avoid expanding parsing scope beyond what can be tested reliably.
- Whether the current matching implementation already supports the target end-to-end workflow.


# 14. Owner-approved MVP scope clarification — 2026-12-27

The project owner confirms that CVMarket.lv should remain an explicitly planned future source alongside NVA CVVP and CV.lv. This is approval to include CVMarket in the product's source strategy and extensible architecture; it is **not** a statement that automated scraping, republication, or any particular access method is permitted by CVMarket.

## MVP versus future completeness

The MVP goal is a working, polished, demonstrable model of the complete user journey, not a fully comprehensive production-grade vacancy aggregation service. The first release should prove that the architecture can accept multiple sources and that one permitted live source can feed the CV-to-matching workflow.

- NVA CVVP is the first live-source priority, subject to access/terms verification.
- CV.lv and CVMarket.lv are approved as planned source integrations in the roadmap and architecture. Their live automated access methods must be verified separately before use.
- Within the three-day MVP timebox, do not require all three portals to be live. Implement the common source-adapter contract so new portals can be added later. Where useful, demonstrate an additional adapter with clearly labelled fixture/sample data; never describe fixtures as live portal data.
- A portal-specific adapter can be added in a later iteration without changing the canonical Vacancy model, matching engine, or UI contract.
- Future expansion may add more sources, richer extraction, scheduling, deduplication improvements, monitoring, and production hardening. These are explicitly outside the minimum MVP acceptance criteria unless already nearly complete.

The intended design is extensible from the start, while implementation remains deliberately small and focused for the portfolio deadline.

# 15. Technical debt backlog — deferred items

## TD-001 — Consolidate pytest configuration

- **Status:** Deferred; not an MVP blocker.
- **Priority:** Low; schedule after the MVP end-to-end workflow is working.
- **Problem:** Pytest settings are defined in both `pytest.ini` and `pyproject.toml`. Local test execution has reported that the configuration in `pyproject.toml` is ignored because `pytest.ini` takes precedence.
- **Impact:** Duplicate configuration can drift over time and make it unclear which settings are actually active.
- **Required work:** Choose one authoritative configuration location, move the required settings there, and remove the duplicate configuration. Preserve the current test discovery, `pythonpath`, coverage measurement, and reporting behavior.
- **Acceptance criteria:**
  1. Pytest reads configuration from one authoritative file only.
  2. The duplicate-configuration warning is gone.
  3. All existing tests still pass.
  4. Coverage and Ruff checks remain successful.
  5. GitHub Actions CI remains green.
- **Implementation note:** Handle this as a separate maintenance task/commit after the MVP core workflow; do not expand the current Vacancy model PR solely to address this warning.
