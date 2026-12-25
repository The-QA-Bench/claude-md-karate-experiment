Feature: Pet API - create pet

  Background:
    * url baseUrl
    * header Content-Type = 'application/json'

  Scenario: Create a pet successfully
    Given path 'pet'
    And request { id: 9001, name: 'Rex', status: 'available' }
    When method post
    Then status 200
    And match response.name == 'Rex'
