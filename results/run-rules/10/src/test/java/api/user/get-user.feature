Feature: User API - get user by username

  Background:
    * url baseUrl
    * def uuid = java.util.UUID.randomUUID() + ''

  @smoke
  Scenario: Verify an existing user is returned by username
    * def username = 'karate_' + uuid
    * def user = { id: '#(~~(Math.random() * 1000000000))', username: '#(username)', firstName: 'Test', lastName: 'User', email: 'test.user@example.com', password: 'dummy-password', phone: '0000000000', userStatus: 1 }

    Given path 'user'
    And request user
    When method post
    Then status 200

    # the public server can take a moment to show a new user
    Given path 'user', username
    And retry until responseStatus == 200
    When method get
    Then status 200
    And match response == user

    Given path 'user', username
    When method delete
    Then status 200

  @negative
  Scenario: Verify an unknown username returns 404
    Given path 'user', 'unknown_' + uuid
    When method get
    Then status 404
    And match response == { code: 1, type: 'error', message: 'User not found' }
