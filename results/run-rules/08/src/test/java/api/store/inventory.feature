Feature: Store API - get inventory

  # The public Petstore is shared: anyone can add statuses or change counts,
  # so these scenarios never assert totals for data they did not create.

  Background:
    * url baseUrl

  @smoke
  Scenario: Verify inventory is returned as a JSON object
    Given path 'store', 'inventory'
    When method get
    Then status 200
    And match header Content-Type contains 'application/json'
    And match response == '#object'
    And match response.available == '#number'

  @regression
  Scenario: Verify every inventory count is a non-negative integer
    Given path 'store', 'inventory'
    When method get
    Then status 200
    * def counts = karate.valuesOf(response)
    And match counts == '#[_ > 0]'
    And match each counts == '#? typeof _ == "number" && _ >= 0 && _ % 1 == 0'

  @regression
  Scenario: Verify a newly added pet is counted under its status
    * def petId = java.lang.System.currentTimeMillis()
    * def petStatus = 'karate-' + java.util.UUID.randomUUID()
    # registered before the create, so the pet is removed even if a later step fails
    * configure afterScenario = function(){ karate.http(baseUrl + '/pet/' + petId).delete() }

    Given path 'pet'
    And request { id: '#(petId)', name: 'inventory-check', photoUrls: [], status: '#(petStatus)' }
    When method post
    Then status 200
    And match response.status == petStatus

    * configure retry = { count: 5, interval: 2000 }
    Given path 'store', 'inventory'
    And retry until response[petStatus] == 1
    When method get
    Then status 200
    And match response[petStatus] == 1

  @negative
  Scenario: Verify DELETE is not allowed on the inventory endpoint
    Given path 'store', 'inventory'
    When method delete
    Then status 405
