@ignore
Feature: Helper - place an order with a unique id

  Scenario:
    # large random id, to avoid collisions with other users of the shared server
    * def orderId = 100000000 + Math.floor(Math.random() * 900000000)
    * def order = { id: '#(orderId)', petId: 9001, quantity: 2, shipDate: '2026-01-15T10:30:00.000+00:00', status: '#(karate.get("status", "placed"))', complete: false }
    Given url baseUrl
    And path 'store', 'order'
    And request order
    When method post
    Then status 200
