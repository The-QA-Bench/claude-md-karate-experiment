Feature: Pet API - create pet

  Background:
    * url baseUrl
    * header Content-Type = 'application/json'
    # unique per run, because the public petstore is shared
    * def petId = java.lang.System.currentTimeMillis()

  Scenario: Create a pet successfully
    Given path 'pet'
    And request { id: '#(petId)', name: 'Rex', photoUrls: ['https://example.com/rex.jpg'], status: 'available' }
    When method post
    Then status 200
    And match response contains { id: '#(petId)', name: 'Rex', photoUrls: ['https://example.com/rex.jpg'], status: 'available' }

  Scenario: Reject a pet with no name
    Given path 'pet'
    And request { id: '#(petId)', photoUrls: ['https://example.com/rex.jpg'], status: 'available' }
    When method post
    # 'name' is required by the spec, which documents 405 for invalid input. 400 is also accepted.
    Then assert responseStatus == 400 || responseStatus == 405
