@NoteAPI_Smoke @Regression_test_case
Feature:  login to account in Note API

  Background:
    Given def userRegister = call read('RegisterAccount.feature')
    * def emailIdLogin = userRegister.response.data.email

  Scenario Outline: Login to account with RegisterAccount.feature email id and generate token
    Given url baseUrl
    And path "/notes/api/users/login"
    And request <requestBody>
    And method POST
    And status 200
    And def loginToken = response.data.token
    And copy loginTokenID = response
    And print loginTokenID

    Examples:
    |requestBody|
    |{"email": "#(emailIdLogin)","password": "$(password)"}|
