Feature: Store API - get order by id

  Background:
    * url baseUrl
    # The server is public and shared, so each scenario uses its own random order id
    * def orderId = Math.floor(Math.random() * 1000000) + 1000
    * def newOrder = { id: '#(orderId)', petId: 9001, quantity: 2, status: 'placed', complete: false }

  @smoke
  Scenario: Verify an existing order is returned by its id
    Given path 'store', 'order'
    And request newOrder
    When method post
    Then status 200

    Given path 'store', 'order', orderId
    When method get
    Then status 200
    And match response.id == orderId

  @regression
  Scenario: Verify the returned order matches the created order and schema
    Given path 'store', 'order'
    And request newOrder
    When method post
    Then status 200

    Given path 'store', 'order', orderId
    When method get
    Then status 200
    And match responseHeaders['Content-Type'][0] contains 'application/json'
    And match response == { id: '#(orderId)', petId: 9001, quantity: 2, shipDate: '##string', status: 'placed', complete: false }

  @negative
  Scenario: Verify a deleted order returns 404
    Given path 'store', 'order'
    And request newOrder
    When method post
    Then status 200

    Given path 'store', 'order', orderId
    When method delete
    Then status 200

    Given path 'store', 'order', orderId
    When method get
    Then status 404
    And match response.message == 'Order not found'

  @negative
  Scenario: Verify a non-numeric order id is rejected as invalid
    Given path 'store', 'order', 'abc'
    When method get
    # The API definition documents 400 for "Invalid ID supplied"
    Then status 400
