@NoteApi_HealthCheck
Feature: Health check for Note API

  Scenario Outline: Health check for Note API
    Given url baseUrl
    And path "/notes/api/health-check"
    Then method GET
    Then status 200
    Then match response.message == '<healthCheckMessage>'
    Examples:
      | healthCheckMessage   |
      | Notes API is Running |