@P0 @vacancy-sources
Feature: Vacancy source collection
  As a job seeker
  I want to collect vacancies from supported sources
  So that I can review opportunities in one place

  Scenario: Collect vacancies from an available source
    Given a vacancy source is configured and available
    When the collection process is executed
    Then valid vacancy records are collected
    And each record retains its source reference

  Scenario: Handle an unavailable source
    Given a configured vacancy source is unavailable
    When the collection process is executed
    Then the source failure is recorded
    And previously collected vacancies remain available

  Scenario: Respect source access restrictions
    Given a vacancy source has documented access restrictions
    When the collection process is configured
    Then the collection method respects those restrictions

  Scenario: Isolate failures between sources
    Given two independent vacancy sources are configured
    And the first source is unavailable
    When vacancies are collected
    Then the second source can still be processed
    And the first source failure is identifiable
