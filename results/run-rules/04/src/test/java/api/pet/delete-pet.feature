Feature: Pet API - delete pet

  Background:
    * url baseUrl
    # The Petstore is a shared public server, so use a random ID to avoid collisions
    * def Random = Java.type('java.util.concurrent.ThreadLocalRandom')
    * def petId = Random.current().nextInt(100000000, 999999999)
    * def pet = { id: '#(petId)', name: 'Rex', status: 'available' }
    # Writes can take a moment to show up on the public server
    * configure retry = { count: 5, interval: 1000 }

  @smoke
  Scenario: Verify an existing pet can be deleted
    Given path 'pet'
    And request pet
    When method post
    Then status 200
    And match response.id == petId

    Given path 'pet', petId
    And retry until responseStatus == 200
    When method delete
    Then status 200
    And match response == { code: 200, type: 'unknown', message: '#("" + petId)' }

  @regression
  Scenario: Verify a deleted pet can no longer be retrieved
    Given path 'pet'
    And request pet
    When method post
    Then status 200
    And match response.id == petId

    Given path 'pet', petId
    And retry until responseStatus == 200
    When method delete
    Then status 200
    And match response.message == '' + petId

    Given path 'pet', petId
    And retry until responseStatus == 404
    When method get
    Then status 404
    And match response.message == 'Pet not found'

  @negative
  Scenario: Verify deleting an already deleted pet returns 404
    Given path 'pet'
    And request pet
    When method post
    Then status 200

    Given path 'pet', petId
    And retry until responseStatus == 200
    When method delete
    Then status 200

    Given path 'pet', petId
    And retry until responseStatus == 404
    When method delete
    Then status 404

  @negative
  Scenario: Verify deleting a non-existent pet returns 404
    Given path 'pet', petId
    When method delete
    Then status 404

  @negative
  Scenario: Verify deleting a pet with a non-numeric ID is rejected
    # The spec documents 400 for an invalid ID, but the live server answers 404
    Given path 'pet', 'abc'
    When method delete
    Then status 404
    And match response.message contains 'NumberFormatException'
