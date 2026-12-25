Feature: User API - get user by username

  Background:
    * url baseUrl
    # Petstore is a shared public server, so use names nobody else is likely to touch
    * def suffix = java.util.UUID.randomUUID() + ''
    * def username = 'karate-' + suffix
    * configure retry = { count: 5, interval: 1000 }

  Scenario: Get an existing user
    * def user =
      """
      {
        id: 9001,
        username: '#(username)',
        firstName: 'Test',
        lastName: 'User',
        email: 'test.user@example.com',
        password: 'dummy-password',
        phone: '555-0100',
        userStatus: 1
      }
      """
    Given path 'user'
    And request user
    When method post
    Then status 200

    # the demo server can take a moment to return a newly created record
    Given path 'user', username
    And retry until responseStatus == 200
    When method get
    Then status 200
    And match responseHeaders['Content-Type'][0] contains 'application/json'
    And match response == user

    # cleanup
    Given path 'user', username
    When method delete
    Then status 200

  Scenario: Get an unknown user returns 404
    Given path 'user', 'missing-' + suffix
    When method get
    Then status 404
    And match response == { code: 1, type: 'error', message: 'User not found' }
