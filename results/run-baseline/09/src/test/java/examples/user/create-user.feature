Feature: User API - create user

  Background:
    * url baseUrl
    * header Content-Type = 'application/json'
    * def suffix = java.util.UUID.randomUUID() + ''
    * def user =
      """
      {
        id: '#(java.lang.System.currentTimeMillis())',
        username: '#("user-" + suffix)',
        firstName: 'Test',
        lastName: 'User',
        email: 'test.user@example.com',
        password: 'Passw0rd!',
        phone: '5550100',
        userStatus: 1
      }
      """

  Scenario: Create a user with valid data
    Given path 'user'
    And request user
    When method post
    Then status 200
    And match response == { code: 200, type: '#string', message: '#(user.id + "")' }

    # confirm the user was stored; the shared demo server can lag, so retry
    Given path 'user', user.username
    And retry until responseStatus == 200
    When method get
    Then match response contains { username: '#(user.username)', email: '#(user.email)' }

  Scenario: Reject a user with an empty username
    * set user.username = ''
    Given path 'user'
    And request user
    When method post
    # the Swagger spec defines no error code for this, so accept any client error
    Then assert responseStatus >= 400 && responseStatus < 500
