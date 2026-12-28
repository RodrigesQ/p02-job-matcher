@P0 @vacancy-search
Feature: Vacancy search and filtering
  As a job seeker
  I want to browse and filter collected vacancies
  So that I can find relevant opportunities

  Scenario: Browse collected vacancies
    Given valid vacancies are stored
    When the user opens the vacancy list
    Then available vacancies are displayed

  Scenario: Filter vacancies by location
    Given vacancies have location information
    When the user applies a location filter
    Then only matching vacancies are included in the results

  Scenario: Open vacancy details
    Given a vacancy is available in the vacancy list
    When the user opens that vacancy
    Then its available details are displayed
    And its original source link is available when provided

  Scenario: Handle unavailable filter values
    Given some vacancies do not contain salary information
    When the user applies a salary filter
    Then vacancies with unknown salary are handled consistently
