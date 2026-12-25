Feature: Pet API - update pet

  Background:
    * url baseUrl
    # the public Petstore is shared, so each scenario works on its own pet
    * def petId = Math.floor(Math.random() * 900000000) + 100000000
    Given path 'pet'
    And request { id: '#(petId)', name: 'Rex', photoUrls: [], status: 'available' }
    When method post
    Then status 200

  @smoke
  Scenario: Verify a pet's name and status can be updated
    Given path 'pet'
    And request { id: '#(petId)', name: 'Max', photoUrls: [], status: 'sold' }
    When method put
    Then status 200
    And match response contains { id: '#(petId)', name: 'Max', status: 'sold' }

  @regression
  Scenario: Verify the updated name and status are returned by a later read
    Given path 'pet'
    And request { id: '#(petId)', name: 'Bella', photoUrls: [], status: 'pending' }
    When method put
    Then status 200
    And match response contains { name: 'Bella', status: 'pending' }

    # reads on the public server can lag behind writes
    * configure retry = { count: 5, interval: 2000 }
    Given path 'pet', petId
    And retry until responseStatus == 200 && response.name == 'Bella' && response.status == 'pending'
    When method get
    Then status 200
    And match response contains { id: '#(petId)', name: 'Bella', status: 'pending' }

  @negative
  Scenario: Verify an update with a malformed JSON body is rejected
    Given path 'pet'
    And header Content-Type = 'application/json'
    And request '{ "id": ' + petId + ', "name": "Max", "status": '
    When method put
    Then status 400

  @negative
  Scenario: Verify an update with a non-numeric id is rejected
    Given path 'pet'
    And request { id: 'not-a-number', name: 'Max', photoUrls: [], status: 'sold' }
    When method put
    # the public Petstore answers 500 here rather than a 4xx
    Then status 500
    And match response.message == 'something bad happened'
