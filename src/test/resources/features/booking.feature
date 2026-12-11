Feature: Booking API Automation

  Background:
    * url 'https://restful-booker.herokuapp.com'
    * header Accept = 'application/json'
    * header Content-Type = 'application/json'

  Scenario: Create a booking
    Given path 'booking'
    And request
      """
      {
        "firstname": "John",
        "lastname": "Smith",
        "totalprice": 100,
        "depositpaid": true,
        "bookingdates": {
          "checkin": "2026-12-15",
          "checkout": "2026-12-20"
        },
        "additionalneeds": "Breakfast"
      }
      """
    When method post
    Then status 200
    And match response.bookingid == '#number'