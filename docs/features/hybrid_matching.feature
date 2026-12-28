@P0 @matching
Feature: Explainable hybrid vacancy matching
  As a job seeker
  I want to understand how vacancies match my profile
  So that I can make informed application decisions

  Scenario: Calculate deterministic matching
    Given a candidate profile contains matching criteria
    And a vacancy contains comparable requirements
    When deterministic matching is executed
    Then a reproducible matching result is produced
    And the evaluated criteria can be inspected

  Scenario: Explain positive matching factors
    Given a vacancy matches some candidate skills and preferences
    When the matching result is displayed
    Then positive matching factors are explained

  Scenario: Identify potential skills gaps
    Given a vacancy requires skills not present in the candidate profile
    When matching is executed
    Then potential skills gaps are identified
    And suggested skills are not presented as confirmed candidate skills

  Scenario: Continue matching without an AI service
    Given an external AI service is unavailable
    When vacancy matching is executed
    Then deterministic matching remains available
    And no fabricated semantic result is presented

  Scenario: Distinguish semantic similarity
    Given semantic matching identifies a related skill
    When the matching explanation is displayed
    Then semantic similarity is distinguishable from an exact skill match
