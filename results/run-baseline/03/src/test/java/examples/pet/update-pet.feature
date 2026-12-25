Feature: Pet API - update pet name and status

  Background:
    * url baseUrl
    # The public Petstore is shared and reads can lag behind writes, so GETs are retried
    * configure retry = { count: 10, interval: 1000 }
    # Random id so runs don't collide with other users of the shared server
    * def petId = 100000000 + ~~(Math.random() * 900000000)
    * def original =
      """
      {
        id: '#(petId)',
        name: 'Rex',
        status: 'available',
        category: { id: 1, name: 'dogs' },
        photoUrls: ['https://example.com/rex.png'],
        tags: [{ id: 1, name: 'karate' }]
      }
      """

    Given path 'pet'
    And request original
    When method post
    Then status 200

    # Make sure the pet is readable before updating it
    Given path 'pet', petId
    And retry until responseStatus == 200
    When method get
    Then status 200

  Scenario Outline: Update name and change status to <newStatus>
    # PUT replaces the whole pet, so send every field and change only two
    * copy updated = original
    * set updated.name = '<newName>'
    * set updated.status = '<newStatus>'

    Given path 'pet'
    And request updated
    When method put
    Then status 200
    And match response == updated

    # Confirm the change was saved and nothing else changed
    Given path 'pet', petId
    And retry until responseStatus == 200 && response.name == '<newName>' && response.status == '<newStatus>'
    When method get
    Then status 200
    And match response == updated

    # Cleanup
    Given path 'pet', petId
    When method delete
    Then status 200

    Examples:
      | newName | newStatus |
      | Max     | available |
      | Bella   | pending   |
      | Charlie | sold      |
