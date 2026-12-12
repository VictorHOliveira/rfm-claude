*** Settings ***
Documentation   Example API suite (https://jsonplaceholder.typicode.com). Replace with the real API.
Resource        ${ROOT}/Resources/Main.robot
Suite Setup     Create Session    api    ${URL_Api}    verify=True
Suite Teardown  Delete All Sessions

*** Test Cases ***
TC-101: Get a post by id
    [Tags]  TC-101  api  smoke
    ${response}=    GET On Session    api    /posts/1    expected_status=200
    ${body}=    Get Response Json    ${response}
    Should Be Equal As Integers    ${body}[id]    1

TC-102: Create a post
    [Tags]  TC-102  api
    ${title}=    FakerLibrary.Sentence
    ${payload}=    Create Dictionary    title=${title}    body=Robot Framework    userId=1
    ${response}=    POST On Session    api    /posts    json=${payload}    expected_status=201
    ${body}=    Get Response Json    ${response}
    Should Be Equal    ${body}[title]    ${title}
