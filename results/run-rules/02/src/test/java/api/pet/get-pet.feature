Feature: Pet API - get pet by id

  Background:
    * url baseUrl
    # Time-based id, so runs don't collide on the shared public server
    * def petId = java.lang.System.currentTimeMillis()

  @smoke
  Scenario: Verify an existing pet is returned by its id
    Given path 'pet'
    And request { id: '#(petId)', name: 'Rex', photoUrls: [], status: 'available' }
    When method post
    Then status 200

    # The public server can lag briefly after a write, so retry the read
    Given path 'pet', '' + petId
    And retry until responseStatus == 200
    When method get
    Then status 200
    And match response contains { id: '#(petId)', name: 'Rex', status: 'available' }

  @negative
  Scenario: Verify a pet that does not exist returns 404
    # This id is never created
    Given path 'pet', '' + petId
    When method get
    Then status 404
    And match response == { code: 1, type: 'error', message: 'Pet not found' }

  @negative
  Scenario: Verify a non-numeric pet id is rejected
    # The Swagger spec documents 400 for an invalid id, but the live server returns 404
    Given path 'pet', 'abc'
    When method get
    Then status 404
    And match response.message contains 'NumberFormatException'
