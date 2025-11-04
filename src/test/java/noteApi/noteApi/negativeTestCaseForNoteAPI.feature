@Regression_test_case
Feature: Negative test case for create ,update,forget and account delete Note  API

  Background:
    Given def token = call read('LoginAndGenerateToken.feature')
    Given def tokenID = token.response.data.token


  Scenario Outline: verify error message while giving different type of invalid data for register a user in API

    #======invalid email=====
    Given url baseUrl
    And path "/notes/api/users/register"
    And request <invalidEmail>
    Then method POST
    Then status 400
    Then match response.message == 'A valid email address is required'

    #=======invalid name========
    And path "/notes/api/users/register"
    And request <invalidName>
    Then method POST
    Then status 400
    Then match response.message == 'User name must be between 4 and 30 characters'

    #=======invalid password======
    And path "/notes/api/users/register"
    And request <invalidPassword>
    Then method POST
    Then status 400
    Then match response.message == 'Password must be between 6 and 30 characters'
    Examples:
      | invalidEmail                                                      | invalidName                                                      | invalidPassword                                                        |
      | {"name": "jayaprkashMjahi","email":123345,"password":"litu@1234"} | {"name":1234,"email":"tesgsgs@gamil.com","password":"litu@1234"} | {"name":"jayaprkashMjahi","email":"tesgsgs@gamil.com","password":1234} |


  Scenario Outline:  Verify error message while giving invalid data in login to note APi
    Given url baseUrl
    And path "/notes/api/users/login"
    And request <incorrectMailPayLod>
    And method POST
    And status 401
    Then match response.message == 'Incorrect email address or password'

    #======invalid password ========
    And path "/notes/api/users/login"
    And request <IncorrectPwdPayLod>
    And method POST
    And status 401
    Then match response.message == 'Incorrect email address or password'

    #========invalid email input=====
    And path "/notes/api/users/login"
    And request <InvalidEmailInputPayLod>
    And method POST
    And status 400
    Then match response.message == 'A valid email address is required'

    #======invalid password input=====
    And path "/notes/api/users/login"
    And request <InvalidPwdInputPayLod>
    And method POST
    And status 400
    Then match response.message == 'Password must be between 6 and 30 characters'

    Examples:
      | incorrectMailPayLod                                      | IncorrectPwdPayLod                                   | InvalidEmailInputPayLod              | InvalidPwdInputPayLod                         |
      | {"email": "testJay@gmail.com","password": "$(password)"} | {"email": "tesgsgs@gamil.com","password": "litu234"} | {"email": 123,"password": "litu234"} | {"email": "tesgsgs@gamil.com","password":123} |


  Scenario: verify error message while giving invalid token in getting user profile in Note API
    Given url baseUrl
    Then path '/notes/api/users/profile'
    Then header X-Auth-Token = "hgvsacvjcca"
    And method GET
    And status 401
    Then match response.message == 'Access token is not valid or has expired, you will need to login'

    #====without header====
    Given url baseUrl
    Then path '/notes/api/users/profile'
    And method GET
    And status 401
    Then match response.message == 'No authentication token specified in x-auth-token header'


  Scenario: verify error message while entering invalid input in name and token in profile name update NoteAPI
    Given url baseUrl
    Then path '/notes/api/users/profile'
    Then request {"name":123}
    Then header X-Auth-Token = tokenID
    Then method PATCH
    Then status 400
    Then match response.message == 'User name must be between 4 and 30 characters'

    #====invalid token message verify========
    Given url baseUrl
    Then path '/notes/api/users/profile'
    Then request {"name":"lituhayatetst"}
    Then header X-Auth-Token = "hdcjhcjsghjcasd"
    Then method PATCH
    Then status 401
    Then match response.message == 'Access token is not valid or has expired, you will need to login'


  Scenario: verify error message while forgot password note API with giving invalid password
    Given url baseUrl
    Then path '/notes/api/users/forgot-password'
    Then request {"email": "hhhhhh@gamil.com"}
    Then method POST
    Then status 401
    Then match response.message == 'No account found with the given email address'

