Feature: Store API - get inventory

  # The public petstore is a shared sandbox: anyone can create pets with any
  # status, so these tests never assume a fixed set of keys or fixed counts.

  Background:
    * url baseUrl
    * def isCount = function(x){ return typeof x == 'number' && x % 1 == 0 && x >= 0 && x <= 2147483647 }

  Scenario: Returns a JSON map of status to quantity
    Given path 'store', 'inventory'
    When method get
    Then status 200
    And match header Content-Type contains 'application/json'
    And match response == '#object'
    And match each karate.valuesOf(response) == '#? isCount(_)'

  Scenario: Accepts the api_key header defined in the spec
    Given path 'store', 'inventory'
    And header api_key = 'special-key'
    When method get
    Then status 200
    And match response == '#object'

  Scenario: Counts a newly added pet under its status
    * def petId = java.lang.System.currentTimeMillis()
    * def petStatus = 'karate-' + java.util.UUID.randomUUID()
    # runs even if an assertion below fails, so the pet is not left behind
    * configure afterScenario = function(){ karate.call('delete-pet.feature', { petId: petId }) }

    Given path 'pet'
    And request { id: '#(petId)', name: 'inventory-check', photoUrls: [], status: '#(petStatus)' }
    When method post
    Then status 200

    # retry because the sandbox can lag behind writes
    Given path 'store', 'inventory'
    And retry until responseStatus == 200 && response[petStatus] == 1
    When method get
    Then match response[petStatus] == 1

  # The next two are not in the Swagger spec; they pin current server behavior

  Scenario: Rejects POST
    Given path 'store', 'inventory'
    And request {}
    When method post
    Then status 405

  Scenario: Rejects an XML Accept header, as the endpoint only produces JSON
    Given path 'store', 'inventory'
    And header Accept = 'application/xml'
    When method get
    Then status 406
