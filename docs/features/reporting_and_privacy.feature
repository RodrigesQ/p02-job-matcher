@P0 @reporting @privacy
Feature: Job-search reporting and privacy
  As a job seeker
  I want to review job-search statistics
  So that I can understand my application activity while protecting personal information

  Scenario: Generate an activity summary
    Given application activities exist within a selected period
    When the user requests an activity report
    Then the report summarizes recorded activities for that period

  Scenario: Report application and interview statistics
    Given application and interview records exist
    When the user requests an extended report
    Then application and interview statistics are included

  Scenario: Review source effectiveness
    Given vacancies from multiple sources have been tracked
    When the user requests source effectiveness information
    Then the report uses available recorded source data

  Scenario: Exclude personal identity data by default
    Given an analytical report is being generated
    When the report content is prepared
    Then personal identity data is excluded by default

  Scenario: Review a report before finalization
    Given a report has been prepared
    When the user opens the report preview
    Then the report can be reviewed before finalization

  Scenario: Distinguish missing data from zero values
    Given a reporting metric has insufficient source data
    When the report is generated
    Then unavailable data is not presented as a zero value
