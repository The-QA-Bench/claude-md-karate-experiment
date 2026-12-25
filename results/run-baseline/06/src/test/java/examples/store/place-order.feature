Feature: Store API - place order (POST /store/order)

  Background:
    * url baseUrl
    * header Content-Type = 'application/json'
    # random id, because the public demo server is shared
    * def orderId = Math.floor(Math.random() * 1000000) + 1000

  Scenario: Place a valid order
    * def order =
      """
      {
        id: '#(orderId)',
        petId: 9001,
        quantity: 2,
        shipDate: '2027-01-15T10:00:00.000+0000',
        status: 'placed',
        complete: false
      }
      """
    Given path 'store', 'order'
    And request order
    When method post
    Then status 200
    # the server may rewrite the UTC offset, e.g. +0000 comes back as +00:00
    And match response == karate.merge(order, { shipDate: '#regex 2027-01-15T10:00:00\\.000(Z|\\+00:?00)' })

  # Expected to FAIL against the public Petstore, which does not validate quantity.
  # The spec lists 400 "Invalid Order" but sets no minimum, so rejecting a
  # negative value is an assumption about the business rule.
  @known-defect
  Scenario Outline: Reject an order with invalid quantity: <reason>
    Given path 'store', 'order'
    And request { id: '#(orderId)', petId: 9001, quantity: '#(quantity)', status: 'placed', complete: false }
    When method post
    Then status 400

    Examples:
      | reason         | quantity!  |
      | negative       | -5         |
      | not a number   | 'abc'      |
      | decimal        | 1.5        |
      | int32 overflow | 2147483648 |
