@Regression_test_case
Feature: End to End test for getting profile ,update profile ,reset password and Delete user in Note API

  Background:
    #----------------create a account and getting token and User name and email id in create account feature file ---------
    Given def token = call read('LoginAndGenerateToken.feature')
    Given def tokenID = token.response.data.token
    * def emailIdLogin = token.response.data.email
    * def userNameIdLogin = token.response.data.name

  Scenario Outline: Get  profile data and verify same user id,name and Email
    Then header X-Auth-Token = tokenID
    Given url baseUrl
    Then path '/notes/api/users/profile'
    And method GET
    And status 200
    Then def message = response.message
    Then match message == '<responseMessageForGettingProfile>'

    #=====matching response email and name to created email and name in createAccount feature file =====
    Then match userNameIdLogin == response.data.name
    Then match emailIdLogin == response.data.email
    Examples:
      | responseMessageForGettingProfile |
      | Profile successful               |

  Scenario Outline: update profile name
    Given url baseUrl
    Then path '/notes/api/users/profile'
    * def newName = '<Name>'
    Then request <requestPayLod>
    Then header X-Auth-Token = tokenID
    Then method PATCH
    Then status 200
    Then match response.message == '<profileUpdateMessage>'
    Then match response.data.name == '#(newName)'
    Examples:
      | profileUpdateMessage       | Name          | requestPayLod          |
      | Profile updated successful | newNameUpdate | {"name": "#(newName)"} |


  Scenario Outline: forget password
    Given url baseUrl
    Then path '/notes/api/users/forgot-password'
    Then request <requestPayLod>
    Then header X-Auth-Token = tokenID
    Then method POST
    Then status 200
    Then match response.message == ('#regex (?i).*'+emailIdLogin+'.*')
    Examples:
      | requestPayLod                |
      | {"email": "#(emailIdLogin)"} |

  Scenario Outline: Logout to note application
    Given url baseUrl
    Then path '/notes/api/users/logout'
    Then header X-Auth-Token = tokenID
    Then method DELETE
    Then status 200
    Then match response.message == '<logoutMessage>'
    Examples:
      | logoutMessage                         |
      | User has been successfully logged out |

  Scenario Outline: Delete same account in API
    Given url baseUrl
    Then path '/notes/api/users/delete-account'
    Then header X-Auth-Token = tokenID
    Then method DELETE
    Then match response.message == '<deleteAccountMessage>'
    Examples:
      | deleteAccountMessage         |
      | Account successfully deleted |










