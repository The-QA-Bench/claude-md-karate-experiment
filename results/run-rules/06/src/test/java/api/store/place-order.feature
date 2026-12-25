Feature: Store API - place order

  Background:
    * url baseUrl
    * path 'store', 'order'
    * header Content-Type = 'application/json'
    * def order = { id: 7, petId: 9001, quantity: 1, status: 'placed', complete: false }

  @smoke
  Scenario: Verify an order with a valid quantity is placed
    Given request order
    When method post
    Then status 200
    And match response == order

  @regression
  Scenario Outline: Verify an order with status <status> is accepted
    * set order.status = '<status>'
    Given request order
    When method post
    Then status 200
    And match response.status == '<status>'

    Examples:
      | status    |
      | approved  |
      | delivered |

  # The spec sets no minimum for quantity. Rejecting a negative one is an assumed business rule.
  @negative
  Scenario: Verify an order with a negative quantity is rejected
    * set order.quantity = -1
    Given request order
    When method post
    Then status 400

  # The spec defines quantity as int32 and documents 400 for an invalid order.
  @negative
  Scenario Outline: Verify an order with a <case> quantity is rejected
    * set order.quantity = <quantity>
    Given request order
    When method post
    Then status 400

    Examples:
      | case         | quantity   |
      | text         | 'abc'      |
      | decimal      | 1.5        |
      | out-of-range | 2147483648 |
