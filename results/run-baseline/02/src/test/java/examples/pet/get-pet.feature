Feature: Pet API - get pet by id

  Background:
    * url baseUrl
    # the public Petstore is shared, so use a random id to avoid clashing with other people's data
    * def petId = Math.floor(Math.random() * 1000000000) + 1000000000
    # writes are not always visible immediately on the public server
    * configure retry = { count: 5, interval: 1000 }

  Scenario: Get an existing pet
    * def pet = { id: '#(petId)', name: 'Rex', photoUrls: ['https://example.com/rex.png'], status: 'available' }
    Given path 'pet'
    And request pet
    When method post
    Then status 200

    Given path 'pet', petId
    And retry until responseStatus == 200
    When method get
    Then status 200
    And match header Content-Type contains 'application/json'
    And match response contains pet

    # clean up
    Given path 'pet', petId
    When method delete
    Then status 200

  Scenario: Get a pet that does not exist
    # delete first so the id is guaranteed to be unused: 200 if it existed, 404 if not
    Given path 'pet', petId
    When method delete
    Then assert responseStatus == 200 || responseStatus == 404

    Given path 'pet', petId
    And retry until responseStatus == 404
    When method get
    Then status 404
    And match response == { code: 1, type: 'error', message: 'Pet not found' }

  Scenario: Get a pet with a non-numeric id
    # the Swagger spec documents 400 for an invalid id, but the public server answers 404
    Given path 'pet', 'abc'
    When method get
    Then status 404
    And match response.message contains 'NumberFormatException'
