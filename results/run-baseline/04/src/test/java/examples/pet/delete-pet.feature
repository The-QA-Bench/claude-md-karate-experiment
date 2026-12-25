Feature: Pet API - delete pet (DELETE /pet/{petId})

  # The Swagger spec lists 400 "Invalid ID supplied", but the live server answers 404
  # for malformed IDs. These tests assert the live behaviour.

  Background:
    * url baseUrl
    * configure retry = { count: 5, interval: 1000 }
    # random IDs, because the public Petstore is shared with other users
    * def randomId = function(){ return java.util.concurrent.ThreadLocalRandom.current().nextLong(1000000000, 9000000000000) }
    * def petId = randomId()

  # helper, only run through call
  @ignore @createPet
  Scenario: create the pet to be deleted
    Given path 'pet'
    And request { id: '#(petId)', name: 'DeleteMe', photoUrls: [], status: 'available' }
    When method post
    Then status 200
    # wait until the pet is readable before the caller deletes it
    Given path 'pet', petId
    And retry until responseStatus == 200
    When method get
    Then status 200

  Scenario: Delete an existing pet
    * call read('@createPet') { petId: '#(petId)' }
    Given path 'pet', petId
    And retry until responseStatus == 200
    When method delete
    Then status 200
    And match response == { code: 200, type: 'unknown', message: '#("" + petId)' }

    Given path 'pet', petId
    And retry until responseStatus == 404
    When method get
    Then status 404
    And match response.message == 'Pet not found'

  Scenario: Delete an existing pet with an api_key header
    * call read('@createPet') { petId: '#(petId)' }
    Given path 'pet', petId
    And header api_key = 'special-key'
    And retry until responseStatus == 200
    When method delete
    Then status 200
    And match response.message == '' + petId

  Scenario: Deleting the same pet twice returns 404 the second time
    * call read('@createPet') { petId: '#(petId)' }
    Given path 'pet', petId
    And retry until responseStatus == 200
    When method delete
    Then status 200

    Given path 'pet', petId
    And retry until responseStatus == 404
    When method delete
    Then status 404

  Scenario: Delete a pet that does not exist
    Given path 'pet', petId
    When method delete
    Then status 404

  Scenario Outline: Delete with an out-of-range ID: <id>
    Given path 'pet', '<id>'
    When method delete
    Then status 404

    Examples:
      | id |
      | 0  |
      | -1 |

  Scenario Outline: Delete with a malformed ID: <id>
    Given path 'pet', '<id>'
    When method delete
    Then status 404
    And match response contains { code: 404, type: 'unknown' }

    Examples:
      | id                   |
      | abc                  |
      | 1.5                  |
      | 99999999999999999999 |

  Scenario: DELETE without a pet ID is not allowed
    Given path 'pet'
    When method delete
    Then status 405
