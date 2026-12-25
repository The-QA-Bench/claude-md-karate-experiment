Feature: Pet API - find by status

  Background:
    * url baseUrl

  @smoke
  Scenario Outline: Verify pets are returned for status <status>
    Given path 'pet', 'findByStatus'
    And param status = '<status>'
    When method get
    Then status 200
    # guards against "match each" passing on an empty list
    And match response == '#[_ > 0]'
    And match each response contains { id: '#number', status: '<status>' }

    Examples:
      | status    |
      | available |
      | pending   |
      | sold      |
