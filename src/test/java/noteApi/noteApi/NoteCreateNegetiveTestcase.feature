@Regression_test_case
Feature: Negative test case for note create , update,delete

  Background:
    Given def token = call read('LoginAndGenerateToken.feature')
    Given def tokenID = token.response.data.token

  Scenario: Verify all error message while create note

    #=======verify error message without giving title data =======
    Given url baseUrl
    Then path '/notes/api/notes'
    Then header X-Auth-Token = tokenID
    Then request {"description": "testing","category": "Home"}
    Then method POST
    Then status 400
    Then match response.message == 'Title must be between 4 and 100 characters'

    #=======verify error message without giving description data =======
    Then path '/notes/api/notes'
    Then header X-Auth-Token = tokenID
    Then request {"title": "testing","category": "Home"}
    Then method POST
    Then status 400
    Then match response.message == 'Description must be between 4 and 1000 characters'

    #=======verify error message without giving category data =======
    Then path '/notes/api/notes'
    Then header X-Auth-Token = tokenID
    Then request {"title": "testing","description": "testingNote"}
    Then method POST
    Then status 400
    Then match response.message == 'Category must be one of the categories: Home, Work, Personal'

     #=======verify error message with invalid token data  =======
    Then path '/notes/api/notes'
    Then header X-Auth-Token = 'sguhdccdcvdjcssygsgy'
    Then request {"title":"notTesting","description": "testing","category": "Home"}
    Then method POST
    Then status 401
    Then match response.message == 'Access token is not valid or has expired, you will need to login'

  Scenario: verify error message while getting all note in Get note API
    Given url baseUrl
    Then path '/notes/api/notes'
    Then header X-Auth-Token = 'dsvvdjvgjcjcgcjs'
    Then method GET
    Then status 401
    Then match response.message == 'Access token is not valid or has expired, you will need to login'


  Scenario: verify error message while getting note By id in  GET note API
      #=======verify error message by giving invalid id path url ===========
    Given url baseUrl
    Then path '/notes/api/notes/65d9e0b255382801413c93'
    Then header X-Auth-Token = tokenID
    Then method GET
    Then status 400
    Then match response.message == 'Note ID must be a valid ID'

      #=======verify error message with invalid token
    Then path '/notes/api/notes/65d9e0b255382801413c93'
    Then header X-Auth-Token = 'hcxvccajacshj'
    Then method GET
    Then status 401
    Then match response.message == 'Access token is not valid or has expired, you will need to login'

  Scenario: verify error message while updating the note in Update Note API
    Given url baseUrl
    Then path '/notes/api/notes'
    Then header X-Auth-Token = tokenID
    Then request {"title": "testhome","description": "testing","category": "Home"}
    Then method POST
    Then status 200
    Then def idNote = response.data.id

    #=====without title ==========
    Then def uriPath = "/notes/api/notes/" + idNote
    Then path uriPath
    Then header X-Auth-Token = tokenID
    Then request {"description": "newgssgsdgdg","completed": false,"category": "Home"}
    Then method PUT
    Then status 400
    Then match response.message == 'Title must be between 4 and 100 characters'

    #=====without Description ==========
    Then def uriPath = "/notes/api/notes/" + idNote
    Then path uriPath
    Then header X-Auth-Token = tokenID
    Then request {"title": "testhome","completed": false,"category": "Home"}
    Then method PUT
    Then status 400
    Then match response.message == 'Description must be between 4 and 1000 characters'

    #=====without completed status ==========
    Then def uriPath = "/notes/api/notes/" + idNote
    Then path uriPath
    Then header X-Auth-Token = tokenID
    Then request {"title": "testhome","description": "testing","category": "Home"}
    Then method PUT
    Then status 400
    Then match response.message == 'Note completed status must be boolean'

    #=====without Category ==========
    Then def uriPath = "/notes/api/notes/" + idNote
    Then path uriPath
    Then header X-Auth-Token = tokenID
    Then request {"title": "testhome","description": "testing","completed": false}
    Then method PUT
    Then status 400
    Then match response.message == 'Category must be one of the categories: Home, Work, Personal'

     #=====invalid token ==========
    Then def uriPath = "/notes/api/notes/" + idNote
    Then path uriPath
    Then header X-Auth-Token = "hgshdjcjdsksd"
    Then request {"title": "testhome","description": "testing","completed": false}
    Then method PUT
    Then status 401
    Then match response.message == 'Access token is not valid or has expired, you will need to login'


  Scenario: verify error message while doing patch operation in Note API
    Given url baseUrl
    Then path '/notes/api/notes'
    Then header X-Auth-Token = tokenID
    Then request {"title": "testhome","description": "testing","category": "Home"}
    Then method POST
    Then status 200
    Then def idNote = response.data.id

    #===== invalid  completed status ==========
    Then def uriPath = "/notes/api/notes/" + idNote
    Then path uriPath
    Then header X-Auth-Token = tokenID
    Then request {"id": "#(idNote)","completed": 123}
    Then method PATCH
    Then status 400
    Then match response.message == 'Note completed status must be boolean'


  Scenario: verify error message for delete a note in note API
    #========verify error message giving wrong note id in path===========
    Given url baseUrl
    Then path '/notes/api/notes/65d9f19b55382801413c94a'
    Then header X-Auth-Token = tokenID
    Then method DELETE
    Then status 400
    Then match response.message == 'Note ID must be a valid ID'

    #========verify error message giving wrong token in ===========
    Then path '/notes/api/notes/65d9f19b55382801413c94a'
    Then header X-Auth-Token = "hvjsddkcs"
    Then method DELETE
    Then status 401
    Then match response.message == 'Access token is not valid or has expired, you will need to login'






















