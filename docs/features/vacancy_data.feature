@P0 @vacancy-data
Feature: Vacancy data normalization and validation
  As a job seeker
  I want vacancy information to be represented consistently
  So that vacancies can be searched and compared reliably

  Scenario: Normalize a valid vacancy
    Given a vacancy contains valid source information
    When the vacancy is processed
    Then its available fields are mapped to the canonical vacancy structure
    And its original source information is retained

  Scenario: Handle missing optional information
    Given a vacancy does not contain an optional salary field
    When the vacancy is processed
    Then the salary is represented as unavailable
    And no salary value is fabricated

  Scenario: Reject or flag an invalid vacancy
    Given a vacancy is missing essential identifying information
    When the vacancy is validated
    Then the vacancy is rejected or marked incomplete
    And the validation outcome is recorded

  Scenario: Preserve source provenance
    Given a vacancy was collected from a supported source
    When the vacancy is normalized
    Then its original source reference remains available
