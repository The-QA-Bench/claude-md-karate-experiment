Feature: Pet API - create pet

  Background:
    * url baseUrl
    * header Content-Type = 'application/json'

  @smoke
  Scenario: Verify a pet is created with valid details
    Given path 'pet'
    And request { id: 9001, name: 'Rex', photoUrls: ['https://example.com/rex.jpg'], status: 'available' }
    When method post
    Then status 200
    And match response.id == 9001
    And match response.name == 'Rex'
    And match response.status == 'available'

  # The spec marks "name" as required and declares 405 "Invalid input"
  @negative
  Scenario: Verify a pet without a name is rejected
    Given path 'pet'
    And request { id: 9002, photoUrls: ['https://example.com/noname.jpg'], status: 'available' }
    When method post
    Then status 405
