@ignore
Feature: Delete a pet (cleanup helper, called by other features)

  Scenario:
    Given url baseUrl
    And path 'pet', petId
    When method delete
    Then status 200
