# PROJEKTA NODOŠANAS DOKUMENTS — P02 JOB MATCHER

**Mērķis:** nodot citam MI visu būtisko kontekstu par projektu, līdzšinējiem lēmumiem un pašreizējo izstrādes stāvokli, lai darbu varētu turpināt bez atkārtotas plānošanas.

**Pēdējais atjauninājums:** 2026-12-23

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

Pirmais TDD uzdevums: **Vacancy kanoniskais datu modelis.**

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

# 8. Lokālā izstrādes vide

Operētājsistēma: Windows.

Shell: Windows PowerShell 5.1.

Projekta lokālā mape:

`C:\Users\rodri\OneDrive\Documents\Portfolio_2026\02-job-matcher`

Aktīvais Git zars:

`feat/hybrid-matcher-and-nva`

Pieejamās Python versijas:
- Python 3.15.3 — `C:\Python315\python.exe`
- Python 3.12 — `C:\Python312\python.exe`
- Python 3.11 — `C:\Python311\python.exe`

Izstrādei izvēlēts Python 3.12.

Esošais `pyproject.toml`:

```toml
[tool.ruff]
line-length = 100
target-version = "py311"

[tool.pytest.ini_options]
testpaths = ["tests"]
pythonpath = ["src"]
addopts = "-ra --cov=job_matcher --cov-report=term-missing"
```

Esošais `.gitignore` jau ignorē:
- `__pycache__/`
- `*.py[cod]`
- `.pytest_cache/`
- `.coverage`
- `coverage.xml`
- `.venv/`
- `venv/`
- `*.db`
- `*.sqlite3`
- `.env`
- `exports/`

Esošā projekta struktūra:
- `.github/`
- `config/`
- `docs/`
- `exports/`
- `scripts/`
- `src/job_matcher/`
- `tests/`
- `pyproject.toml`
- `.gitignore`

`src/job_matcher/` un `tests/` pēdējās pārbaudes laikā bija tukši.

GitHub Actions workflow eksistē:

`.github/workflows/ci.yml`

Tā saturs vēl nav pārbaudīts.

Pēdējā `git status --short` rezultātā bija šādi neizsekoti elementi:

```text
?? docs/backlog/
?? docs/requirements/
?? scripts/
?? technology-review-input.txt
```

Tie ir lietotāja projekta faili. Tos nedrīkst dzēst, pārrakstīt vai ignorēt bez lietotāja skaidras atļaujas.

# 9. Pašreizējais izstrādes progress

**Plānošana un Kanban:**
- Astoņi GitHub Issues izveidoti.
- Visi piešķirti `RodrigesQ`.
- Etiķetes izveidotas un piešķirtas.
- Estimate vērtības iestatītas.
- Sprint 1 un Sprint 2 iterācijas izveidotas.
- Kanban manuāli sakārtots.
- Sprint 1 uzdevumiem piešķirts Sprint 1.

**Tehniskā izstrāde:**
- Python un projekta konfigurācija pārbaudīta.
- Ruff un pytest konfigurācija eksistē.
- Tukšas `src/job_matcher/` un `tests/` mapes.
- Esošais CI workflow vēl jāpārbauda.
- Virtuālā vide vēl nav izveidota.
- Jaunas atkarības vēl nav instalētas.
- Pirmais TDD tests vēl nav uzrakstīts.
- Lietotnes kods vēl nav ieviests.

# 10. Tūlīt nākamie soļi

Lietotājam jau iedots šāds PowerShell komandu bloks, kuru viņš plāno izpildīt:

```powershell
# Izveido virtuālo vidi
py -3.12 -m venv .venv

# Aktivizē to
.\.venv\Scripts\Activate.ps1

# Pārbauda Python versiju
python --version

# Atjaunina pip
python -m pip install --upgrade pip

# Instalē sākuma atkarības
python -m pip install streamlit sqlalchemy pydantic httpx python-dotenv pytest pytest-cov ruff
```

Pēc tam jāpārbauda:

```powershell
Get-Content .\.github\workflows\ci.yml
python -m pip list
git status --short
```

Šīs komandas vēl nav izpildītas — jāgaida lietotāja rezultāts.

Tālāk:
1. Pārbaudīt esošo CI.
2. Pārskatīt `pyproject.toml` un papildināt to, saglabājot esošo konfigurāciju.
3. Izveidot minimālu projekta struktūru.
4. Sākt ar Vacancy modeļa TDD testiem.
5. Ieviest modeli.
6. Pievienot SQLite persistence slāni.
7. Ieviest avotu adaptera līgumu.
8. Sākt pirmo Latvijas vakances avota integrāciju.
9. Izveidot minimālu Streamlit lietotni.

# 11. Darba noteikumi nākamajam MI

Šie noteikumi ir īpaši svarīgi.

**Lietotājs ir vienīgais izstrādātājs.** MI ir tehniskais palīgs, kas vada procesu, izskaidro lēmumus, sagatavo komandas un pārbauda rezultātus.

1. Lietotājs pats izpilda PowerShell komandas.
2. Neapgalvot, ka lokāli faili ir izmainīti vai pārbaudīti, ja lietotājs nav atsūtījis to saturu vai rezultātu.
3. Dot konkrētas, izpildāmas PowerShell 5.1 komandas.
4. Nepiedāvāt lielus, neskaidrus uzdevumu blokus, ja iespējams strādāt pa maziem pārbaudāmiem soļiem.
5. Izmantot TDD — vispirms tests, tad implementācija.
6. Neveikt nevajadzīgu arhitektūras pārplānošanu.
7. Neieviest mikroservisus MVP.
8. Neizdomāt vai nepamatoti pieņemt, ka kāds darba sludinājumu portāls atļauj scraping. Pārbaudīt avota piekļuves nosacījumus.
9. Neizmantot maksas AI API kā obligātu lietotnes atkarību.
10. Saglabāt esošos lietotāja failus un konfigurāciju.
11. Pirms kļūdu labošanas pārbaudīt faktisko kļūdas izvadi.
12. Skaidri nošķirt izpildītos darbus no ieteiktajiem darbiem.
13. Neveikt Git commit vai push bez lietotāja skaidras atļaujas.
14. Neveidot jaunus GitHub Issues vai mainīt Project struktūru bez atļaujas.
15. Lietotājs vēlas pēc iespējas ātrāk iegūt strādājošu portfolio produktu, tāpēc prioritāte ir praktiska realizācija, nevis bezgalīga dokumentēšana.

# 12. Sākuma instrukcija jaunajam MI

Turpini darbu no 10. sadaļā norādītā punkta.

Vispirms sagaidi lietotāja rezultātus par Python 3.12 virtuālās vides izveidi un atkarību instalēšanu.

Pēc tam pārbaudi CI konfigurāciju un sāc pirmo TDD ciklu — Vacancy datu modeli.

Neatkārto jau paveikto plānošanu un neprasi lietotājam vēlreiz izskaidrot projekta mērķi vai tehnoloģiju izvēli.

**Galvenais princips: mazāk plānošanas, vairāk strādājoša koda.**