@P0 @candidate-profile
Feature: Candidate profile management
  As a job seeker
  I want to maintain my professional profile
  So that vacancy matching can use my skills and preferences

  Scenario: Create a candidate profile
    Given no candidate profile exists
    When the user enters professional information
    And saves the profile
    Then the candidate profile is stored

  Scenario: Update candidate skills
    Given a candidate profile exists
    When the user updates the skills list
    Then the updated skills are available for matching

  Scenario: Leave optional information unspecified
    Given a candidate profile is being created
    When the user leaves an optional field empty
    Then the profile can still be saved
    And the missing information is not treated as confirmed data

  Scenario: Review extracted CV information
    Given candidate information has been extracted from a CV
    When the extracted information is presented
    Then the user can review it before adding it to the profile
