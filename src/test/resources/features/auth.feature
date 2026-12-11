
Feature: Shared authentication

  Scenario: Generate authentication token

    Given url baseUrl
    And path 'auth'

    * def credentials =
      """
      {
        "username": "#(username)",
        "password": "#(password)"
      }
      """

    And request credentials
    When method post

    Then status 200

    And match response.token == '#string'

    * def token = response.token
