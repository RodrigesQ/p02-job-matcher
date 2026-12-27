Feature: Daudzavotu vakanču ievākšana, filtrēšana un atlase pēc pamatkritērijiem

  Scenario: 1. Vakanču iegūšana un normalizēšana no Latvijas portāliem
    Given ir konfigurēti avoti "cv.lv" un "cvvp.nva.gov.lv" (caur atbalstītiem eksportiem/savienotājiem)
    And ir ielādēta prasmju matrica no config/skills_matrix.json
    When tiek palaists vakanču ievākšanas cikls
    Then katra vakance tiek normalizēta laukos: title, company, source, url, description, remote_eligibility
    And katrai vakancei tiek aprēķināts sākotnējais score (0..100)

  Scenario: 2. Hibrīda atbilstības vērtēšana ar MI rezervi (offline/CI)
    Given config/skills_matrix.json satur CV prasmes (Python, SQL, JavaScript, PHP, React, Laravel, Docker, GitHub, Data Analysis, Cybersecurity, IT Support, Data Entry, AI, Vibe Coding)
    And nav iestatīts GEMINI_API_KEY
    When tiek izsaukta hybrid_match()
    Then tiek atgriezti score, matched_skills, missing_keywords un vismaz viens ieteikums bez tīkla kļūdām

  Scenario: 3. Atkārtotā 12:00 ievākšana saglabā Applied vēsturi
    Given SQLite datubāzē jau ir vakance ar statusu "Applied" un applied_date "2026-12-20"
    When 12:00 cikls atkārtoti importē to pašu vakanci ar statusu "New"
    Then netiek izveidots dublikāts
    And hidden paliek 0, statuss paliek "Applied" un applied_date saglabājas "2026-12-20"
    And tiek pievienota piezīme par iespēju apsvērt atkārtotu kontaktu pie jaunas informācijas

  Scenario: 4. Ārvalstu attālināto vakanču filtrs darbam no Latvijas
    Given tiek importētas vakances no Latvijas un ārvalstu attālinātajiem avotiem
    When tiek piemērots attālinātā darba atbilstības filtrs
    Then vakances ar atļauju strādāt no Latvijas tiek izceltas
    And vakances ar ģeogrāfiskiem ierobežojumiem tiek atzīmētas ar iemeslu (nevis klusi izdzēstas)

  Scenario: 5. NVA darba meklētāja dienasgrāmatas eksports
    Given SQLite satur gan "Applied" (ar datumu), gan "New"/"Shortlisted" vakances
    When tiek izsaukta export_nva_diary()
    Then tiek izveidots atsevišķs fails ar datumu, avotiem, statusiem un dienas kopsavilkumu

  Scenario: 6. Bojātu ievaddatu droša apstrāde
    Given importējamais fails satur tukšu rindu vai bojātu JSON fragmentu
    When tiek palaists imports
    Then process nenokrīt bez paskaidrojuma, bet atgriež strukturētu kļūdas ziņojumu
