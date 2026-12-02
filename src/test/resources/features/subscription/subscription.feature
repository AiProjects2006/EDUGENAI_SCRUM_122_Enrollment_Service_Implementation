@subscription
Feature: Subscription API Tests

  Background:
    * url baseUrl
    * def subscriptionEndpoint = '/api/v1/subscriptions'

  @smoke
  Scenario: Create and retrieve subscription
    * def payload = read('classpath:testdata/subscription-request.json')
    * set payload.userId = Math.floor(Math.random() * 100000) + 40000

    Given path subscriptionEndpoint
    And request payload
    When method post
    Then status 201
    And match response.userId == payload.userId

    Given path subscriptionEndpoint, 'user', payload.userId
    When method get
    Then status 200
    And match response.userId == payload.userId
