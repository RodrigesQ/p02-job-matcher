@P0 @application-tracking
Feature: Saved vacancies and application tracking
  As a job seeker
  I want to save vacancies and record application activities
  So that I can manage my job search

  Scenario: Save a vacancy
    Given a vacancy is available
    When the user saves the vacancy
    Then the vacancy appears in the shortlist

  Scenario: Update application status
    Given a vacancy has an application record
    When the user changes its application status
    Then the updated status is stored

  Scenario: Record an application activity
    Given an application record exists
    When the user records an activity with a date and type
    Then the activity is added to the application history

  Scenario: Preserve application history after vacancy expiration
    Given an application is associated with a vacancy
    When the vacancy becomes expired
    Then the application history remains available
