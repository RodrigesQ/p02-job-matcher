Feature: Hibrīda vakances analīze, daudzavotu 12:00 ievākšana un NVA dienasgrāmata

  Scenario: 1. Hibrīda saskaņošana ar pilnu CV prasmju matricu un MI rezervi
    Given config/skills_matrix.json satur prasmes no CV: Python, SQL, JavaScript, PHP, React, Laravel, Docker, GitHub, Data Analysis, Cybersecurity, IT Support, Data Entry, AI un Vibe Coding
    And vakance apraksta "Junior Data Analyst / IT Support L1 with SQL, Python, API and troubleshooting"
    When tiek izsaukta hybrid_match() bez GEMINI_API_KEY
    Then deterministiskais score (0-100), matched_skills un missing_keywords tiek aprēķināti bez tīkla kļūdām
    And MI/fallback slānis atgriež vismaz vienu ieteikumu

  Scenario: 2. Daudzavotu 12:00 re-imports saglabā Applied un datumu bez paslēpšanas
    Given SQLite datubāzē jau ir "Two Circles | Vibe Coder" ar statusu "Applied" un applied_date "2026-12-20"
    When 12:00 cikls atkārtoti importē to pašu vakanci no cvvp.nva.gov.lv, cv.lv vai cita avota ar statusu "New"
    Then vecais ieraksts netiek dublēts
    And vakance netiek paslēpta (hidden == 0)
    And statuss paliek "Applied" ar applied_date "2026-12-20" un atzīmi par atkārtota kontakta apsvēršanu pie jaunas informācijas

  Scenario: 3. Ārvalstu attālināto vakanču filtrēšana pēc atbilstības darbam no Latvijas
    Given tiek importētas vakances no Latvijas portāliem (CVVP, cv.lv) un ārvalstu attālinātajiem avotiem
    When tiek piemērots attālinātā darba noteikumu filtrs
    Then tiek izceltas vakances, kurās atļauts strādāt attālināti no Latvijas (vai ES/attālināti)
    And vakances ar skaidru aizliegumu strādāt no Latvijas tiek atzīmētas kā nepiemērotas (nevis klusi pazūd bez iemesla)

  Scenario: 4. NVA darba meklētāja dienasgrāmatas eksports atsevišķā failā
    Given SQLite satur gan "Applied" (ar datumu un avotu), gan "New"/"Shortlisted" vakances
    When tiek izsaukta export_nva_diary(date="2026-12-21", out_path="exports/nva/nva_dienasgramata_2026-12-21.md")
    Then tiek izveidots atsevišķs fails ar datumu, avotiem, pieteikto sarakstu, nepieteikto sarakstu un kopsavilkumu
