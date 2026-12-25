Feature: User API - create user

  Background:
    * url baseUrl
    * def userId = java.lang.System.currentTimeMillis()
    * def user =
      """
      {
        id: '#(userId)',
        username: '#("karate_" + userId)',
        firstName: 'Test',
        lastName: 'User',
        email: 'test.user@example.com',
        password: 'Passw0rd!',
        phone: '5550100',
        userStatus: 1
      }
      """

  @smoke
  Scenario: Verify a valid user is created
    Given path 'user'
    And request user
    When method post
    Then status 200
    And match response.code == 200
    And match response.message == '' + userId

  @negative
  Scenario: Verify a user with an empty username is rejected
    * set user.username = ''
    Given path 'user'
    And request user
    When method post
    Then status 400
