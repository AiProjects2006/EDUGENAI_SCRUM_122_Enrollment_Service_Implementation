@preference
Feature: Learning Preference API Tests

  Background:
    * url baseUrl
    * def preferenceEndpoint = '/api/v1/preferences'

  @smoke
  Scenario: Create and retrieve learning preference
    * def payload = read('classpath:testdata/learning-preference-request.json')
    * set payload.userId = Math.floor(Math.random() * 100000) + 30000

    Given path preferenceEndpoint
    And request payload
    When method post
    Then status 201
    And match response.userId == payload.userId
    And match response.learningStyle == payload.learningStyle

    Given path preferenceEndpoint, 'user', payload.userId
    When method get
    Then status 200
    And match response.userId == payload.userId
