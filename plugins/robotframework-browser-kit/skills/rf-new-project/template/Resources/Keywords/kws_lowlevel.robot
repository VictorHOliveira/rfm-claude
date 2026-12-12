*** Settings ***
Documentation  Technical keywords and custom Python libraries.
...            Put Python libraries next to this file and import them in Resources/Main.robot.
Resource  ${ROOT}/Resources/Main.robot

*** Keywords ***
Get Response Json
    [Arguments]    ${response}
    [Documentation]    Returns the JSON body of a RequestsLibrary response.
    ...
    ...    *Input Arguments:*
    ...    | *Name* | *Description* |
    ...    | response | response returned by GET On Session / POST On Session |
    ...
    RETURN    ${response.json()}
