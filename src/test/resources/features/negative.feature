
Feature: RESTful Booker Negative API Testing

  Background:
    * url 'https://restful-booker.herokuapp.com'
    * header Accept = 'application/json'
    * header Content-Type = 'application/json'


  Scenario: Update booking without authentication token

    Given path 'booking', 1

    And request
      """
      {
        "firstname": "NoAuth",
        "lastname": "Test",
        "totalprice": 100,
        "depositpaid": true,
        "bookingdates": {
          "checkin": "2026-12-20",
          "checkout": "2026-12-22"
        },
        "additionalneeds": "None"
      }
      """

    When method put

    Then status 403


  Scenario: Update booking with invalid token

    Given path 'booking', 1
    And header Cookie = 'token=invalid-token'

    And request
      """
      {
        "firstname": "BadToken",
        "lastname": "Test",
        "totalprice": 100,
        "depositpaid": true,
        "bookingdates": {
          "checkin": "2026-12-20",
          "checkout": "2026-12-22"
        },
        "additionalneeds": "None"
      }
      """

    When method put

    Then status 403


  Scenario: Fetch unknown booking ID

    Given path 'booking', 999999999

    When method get

    Then status 404


  Scenario: Create booking using malformed JSON

    Given path 'booking'
    And header Content-Type = 'application/json'

    And request '{"firstname":"Broken",'

    When method post

    Then assert responseStatus >= 400

