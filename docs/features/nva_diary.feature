@P0 @nva-diary
Feature: NVA job-search activity diary
  As a job seeker
  I want to generate an NVA activity diary
  So that I can review and prepare my job-search activity documentation

  Scenario: Generate a diary with valid activity data
    Given required diary information is available
    And the user has recorded job-search activities
    When the user requests diary generation
    Then a PDF diary is generated using the approved template mapping

  Scenario: Identify missing required information
    Given required diary information is missing
    When the user requests diary generation
    Then missing information is reported
    And incomplete output is not presented as finalized

  Scenario: Preview a generated diary
    Given a diary PDF has been generated
    When the user opens the preview
    Then the document can be reviewed before finalization

  Scenario: Generate additional activity pages
    Given the recorded activities exceed the initial four activity sections
    When the diary is generated
    Then additional pages are included
    And recorded activities are not silently omitted

  Scenario: Confirm diary information
    Given a diary preview is available
    When the user reviews and confirms the information
    Then the document can be saved for further use

  Scenario: Avoid guaranteeing official acceptance
    Given a diary PDF has been generated
    When the output is presented to the user
    Then the system does not claim guaranteed NVA acceptance
