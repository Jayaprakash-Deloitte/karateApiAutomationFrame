@NoteAPI_Smoke @Regression_test_case @lt1
Feature: Register a new User

  Background:
    Given def util = read('file:src/test/java/noteApi/utils/util.js')
    * def randomString = util().random_string(10)

    * def requestPayLod =
    """{
          "name": "jayaprkashMjahi",
          "email": "test5gm4@gmail.com",
           "password": "$(password)"
    }
    """

    #====Changing email value to random email by using util function =======
    * requestPayLod.email = randomString + "@gmail.com"
    * print requestPayLod

  Scenario: create account and logging to account
    Given url baseUrl
    And path "/notes/api/users/register"
    And request requestPayLod
    Then method POST
    Then status 201
    And def email = response.data.email
    And print response
