Feature: Store API - GET /store/order/{orderId}

  Background:
    * url baseUrl
    * def orderSchema =
      """
      {
        id: '#number',
        petId: '#number',
        quantity: '#number',
        shipDate: '#regex \\d{4}-\\d{2}-\\d{2}T.+',
        status: '#regex placed|approved|delivered',
        complete: '#boolean'
      }
      """
    * def notFound = { code: 1, type: 'error', message: 'Order not found' }

  Scenario Outline: Return an existing order with status <status>
    * def created = call read('create-order.feature') { status: '<status>' }
    Given path 'store', 'order', created.orderId
    And header Accept = 'application/json'
    When method get
    Then status 200
    And match responseHeaders['Content-Type'][0] contains 'application/json'
    And match response == orderSchema
    And match response == created.order
    # cleanup
    Given path 'store', 'order', created.orderId
    When method delete
    Then status 200

    Examples:
      | status    |
      | placed    |
      | approved  |
      | delivered |

  Scenario: Return an existing order as XML
    * def created = call read('create-order.feature')
    Given path 'store', 'order', created.orderId
    And header Accept = 'application/xml'
    When method get
    Then status 200
    And match responseHeaders['Content-Type'][0] contains 'application/xml'
    And match //Order/id == '' + created.orderId
    And match //Order/petId == '9001'
    And match //Order/quantity == '2'
    And match //Order/status == 'placed'
    And match //Order/complete == 'false'
    # cleanup
    Given path 'store', 'order', created.orderId
    When method delete
    Then status 200

  Scenario: Return 404 for a deleted order
    * def created = call read('create-order.feature')
    Given path 'store', 'order', created.orderId
    When method delete
    Then status 200

    Given path 'store', 'order', created.orderId
    When method get
    Then status 404
    And match response == notFound

  # The spec documents 400 "Invalid ID supplied" (valid ids are integers from 1 to 10).
  # The live server returns 404 instead, so these currently fail.
  @spec-deviation
  Scenario Outline: Return 400 for invalid order id <orderId>
    Given path 'store', 'order', '<orderId>'
    When method get
    Then status 400

    Examples:
      | orderId              |
      | 0                    |
      | -1                   |
      | abc                  |
      | 1.5                  |
      | 99999999999999999999 |
