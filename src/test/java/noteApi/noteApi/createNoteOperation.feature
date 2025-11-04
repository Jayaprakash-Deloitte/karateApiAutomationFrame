@Regression_test_case
Feature: End to end note creation,update and delete operation

  Background:

    #=======getting token in create account feature file
    Given def token = call read('LoginAndGenerateToken.feature')
    Given def tokenID = token.response.data.token

  Scenario Outline: End to End note create to delete note verification
    #========create a note in create note API==========
    Given url baseUrl
    Then path '/notes/api/notes'
    Then header X-Auth-Token = tokenID
    Then request {"title": "testhome","description": "testing","category": "Home"}
    Then method POST
    Then status 200
    Then def idNote = response.data.id
    Then def titleNote = response.data.title
    Then def descriptionNote = response.data.description
    Then def categoryNote = response.data.category

    #==============get all notes in get Note API ===========
    Then path '/notes/api/notes'
    Then header X-Auth-Token = tokenID
    Then method GET
    Then status 200
    Then match response.message == '<getNoteAllMessage>'
    Then match response.data[0].id == idNote

  #==============get particular notes by ID  in get Note API ===========
    Then path '/notes/api/notes'
    Then header X-Auth-Token = tokenID
    Then request {"id": "#(idNote)"}
    Then method GET
    Then status 200
    Then match response.data[0].title == titleNote
    Then match response.data[0].description == descriptionNote
    Then match response.data[0].category == categoryNote

   #==============Update note title for particular not by ID in note update API ===========
    Then def uriPath = "/notes/api/notes/" + idNote
    Then path uriPath
    Then header X-Auth-Token = tokenID
    Then request {"id": "#(idNote)","title": "newTitle","description": "newgssgsdgdg","completed": false,"category": "Home"}
    Then method PUT
    Then status 200
    Then match response.message == '<updateNoteSuccessfulMessage>'
    Then match response.data.id == idNote
    Then match response.data.title == 'newTitle'

    #==============completed one not by id in note update API ===========
    Then path uriPath
    Then header X-Auth-Token = tokenID
    Then request {"id": "#(idNote)","completed": true}
    Then method PATCH
    Then status 200
    Then match response.message == '<updateNoteSuccessfulMessage>'
    Then match response.data.id == idNote
    Then match response.data.completed == true

   #==============Delete the note by ID in note delete API===========
    Then path uriPath
    Then header X-Auth-Token = tokenID
    Then request {"id": "#(idNote)"}
    Then method DELETE
    Then status 200
    Then match response.message == '<deleteNoteSuccessfulMessage>'

   Examples:
    |getNoteAllMessage|updateNoteSuccessfulMessage|deleteNoteSuccessfulMessage|
    |Notes successfully retrieved|Note successfully Updated|Note successfully deleted|









