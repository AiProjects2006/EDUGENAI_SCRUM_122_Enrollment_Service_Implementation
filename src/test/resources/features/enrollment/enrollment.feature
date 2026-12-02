@enrollment
Feature: Enrollment API Tests

  Background:
    * url baseUrl
    * def enrollmentEndpoint = '/api/v1/enrollments'

  @smoke
  Scenario: Create and retrieve an enrollment
    * def payload = read('classpath:testdata/enrollment-request.json')
    * set payload.userId = Math.floor(Math.random() * 100000) + 10000
    * set payload.courseId = Math.floor(Math.random() * 100000) + 20000

    Given path enrollmentEndpoint
    And request payload
    When method post
    Then status 201
    And match response.enrollmentId == '#number'
    And match response.userId == payload.userId
    And match response.courseId == payload.courseId

    * def createdId = response.enrollmentId

    Given path enrollmentEndpoint, createdId
    When method get
    Then status 200
    And match response.enrollmentId == createdId

  Scenario: Get all enrollments
    Given path enrollmentEndpoint
    When method get
    Then status 200
    And match response == '#[]'
