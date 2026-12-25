Feature: Pet API - find pets by status

  Background:
    * url baseUrl

  Scenario Outline: Find pets with status <status>
    Given path 'pet', 'findByStatus'
    And param status = '<status>'
    When method get
    Then status 200
    And match header Content-Type contains 'application/json'
    And match response == '#[]'
    And match each response contains { id: '#number', status: '<status>' }

    Examples:
      | status    |
      | available |
      | pending   |
      | sold      |
