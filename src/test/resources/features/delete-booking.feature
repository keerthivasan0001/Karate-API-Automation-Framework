

Feature: Delete Booking API

  Background:
    * url 'https://restful-booker.herokuapp.com'
    * header Accept = 'application/json'
    * header Content-Type = 'application/json'

  Scenario: Delete an existing booking

    # First create a booking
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

    # Extract booking ID from response
    * def bookingId = response.bookingid
    * print 'Created Booking ID:', bookingId

    # Generate authentication token
    Given path 'auth'
    And request
      """
      {
        "username": "admin",
        "password": "password123"
      }
      """
    When method post
    Then status 200

    * def token = response.token

    # Delete the created booking
    Given path 'booking', bookingId
    And header Cookie = 'token=' + token
    When method delete
    Then status 201
