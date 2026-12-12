*** Settings ***
Documentation  Steps of tests (business level). Suites call only keywords from this file.
Resource  ${ROOT}/Resources/Main.robot

*** Keywords ***
############# OPEN/CLOSE BROWSERS #############
Open Application
    [Arguments]  ${url}=${URL_Base}  ${browser}=${BROWSER}  ${headless}=${HEADLESS}
    [Documentation]  Suite setup: opens a browser, a context and a page on "url".
    ...
    ...    *Input Arguments:*
    ...    | *Name* | *Description* |
    ...    | url | page to open (default URL_Base) |
    ...    | browser | chromium, firefox or webkit (default BROWSER) |
    ...    | headless | True or False (default HEADLESS) |
    ...
    New Browser    browser=${browser}    headless=${headless}
    New Context    viewport={'width': 1366, 'height': 768}
    New Page       ${url}

Close Application
    [Documentation]  Suite teardown: closes every browser opened by the suite.
    Close Browser    ALL

############# NAVIGATION #############
Navigate To "${page}"
    [Documentation]    Click on element identified by "dict_pages" and "page".
    ...
    ...    *Input Arguments:*
    ...    | *Name* | *Description* |
    ...    | page | key of dict_pages to click |
    ...
    Click    ${dict_pages}[${page}]

############# LOGIN AND LOGOUT #############
Login As "${user}"
    [Documentation]    Writes the email and password of the "user" dictionary and clicks on login.
    ...
    ...    *Input Arguments:*
    ...    | *Name* | *Description* |
    ...    | user | name of a user dictionary in Data/Variables (ex.: User_01) |
    ...
    ${data}=    Set Variable    ${${user}}
    ${password}=    Set Variable    ${data}[password]
    Write    ${signin_email_field}    ${data}[email]
    Write Password    ${signin_password_field}    ${password}
    Click    ${signin_login_button}

Logout
    [Documentation]    Opens the menu and clicks on logout.
    Click    ${menu_button}
    Click    ${signout_button}

############# CHOOSE AND SEARCH #############
Choose a "${locator}" of "${value}" items
    [Documentation]    Selects "value" in the dropdown identified by "locator".
    ...
    ...    *Input Arguments:*
    ...    | *Name*   | *Description* |
    ...    | locator  | key of dict_search with the dropdown |
    ...    | value    | label of the option |
    ...
    Select Options By    ${dict_search}[${locator}]    label    ${value}

Add "${item}" to the cart
    [Documentation]    Clicks on the add-to-cart button of "item".
    ...
    ...    *Input Arguments:*
    ...    | *Name*  | *Description* |
    ...    | item    | key of dict_search with the button |
    ...
    Click    ${dict_search}[${item}]

############# REGISTER #############
Fill checkout information
    [Documentation]    Fills the checkout form with fake data and continues.
    Enter Name To "Name"
    Enter Surname To "Surname"
    Enter Postal Code To "Postal Code"
    Click    ${dict_register}[Continue]

############# VALIDATIONS #############
Verify Name Of "${option}" Is Visible As "${value}"
    [Documentation]    Checks that the element "option" has the text of the "name" key of the "value" dictionary.
    ...
    ...    *Input Arguments:*
    ...    | *Name*  | *Description* |
    ...    | option  | key of dict_validations |
    ...    | value   | name of a user dictionary (ex.: User_01) |
    ...
    ${data}=    Set Variable    ${${value}}
    Get Text    ${dict_validations}[${option}]    ==    ${data}[name]

Verify if "${option}" contains "${text}"
    [Documentation]    Checks that the element "option" contains "text".
    ...
    ...    *Input Arguments:*
    ...    | *Name*  | *Description* |
    ...    | option  | key of dict_validations |
    ...    | text    | expected partial text |
    ...
    Get Text    ${dict_validations}[${option}]    contains    ${text}

Verify if page contain "${locator}" visible
    [Documentation]    Waits until the element "locator" is visible.
    ...
    ...    *Input Arguments:*
    ...    | *Name*    | *Description* |
    ...    | locator   | key of dict_validations |
    ...
    Wait For Elements State    ${dict_validations}[${locator}]    visible

############# CLICKS #############
Click
    [Arguments]    ${locator}
    [Documentation]    Clicks on the element identified by "locator" (Browser auto-waits for it).
    ...
    ...    *Input Arguments:*
    ...    | *Name*    | *Description* |
    ...    | locator   | selector of the element to click |
    ...
    Browser.Click    ${locator}

Click On "${locator}"
    [Documentation]    Click on element identified by "locator".
    ...
    ...    *Input Arguments:*
    ...    | *Name* | *Description* |
    ...    | locator | key of dict_click |
    ...
    Click    ${dict_click}[${locator}]

############# WRITES #############
Write
    [Arguments]    ${locator}    ${text}
    [Documentation]    Writes "text" on the element identified by "locator".
    ...
    ...    *Input Arguments:*
    ...    | *Name*    | *Description* |
    ...    | locator   | selector of the element |
    ...    | text      | text to write |
    ...
    Fill Text    ${locator}    ${text}

Write Password
    [Arguments]    ${locator}    ${password}
    [Documentation]    Writes "password" without showing it in the logs.
    ...
    ...    *Input Arguments:*
    ...    | *Name*    | *Description* |
    ...    | locator   | selector of the element |
    ...    | password  | password to write |
    ...
    Fill Secret    ${locator}    $password

############# EVIDENCES #############
Define directory to save evidences
    [Documentation]  Test setup: uses the TC-nnn tag of the test to create
    ...              Results/<CURRENT_TIME>/screenshots/<TC-nnn> and saves it in ${EVIDENCE_PATH}.
    ${TEST_ID}=  Set Variable  ${TEST NAME}
    FOR  ${tag}  IN  @{TEST TAGS}
        IF  $tag.upper().startswith('TC')
            ${TEST_ID}=  Set Variable  ${tag}
            BREAK
        END
    END
    ${EVIDENCE_PATH}=  Set Variable  ${ROOT}${/}Results${/}${CURRENT_TIME}${/}screenshots${/}${TEST_ID}
    Create Directory  ${EVIDENCE_PATH}
    Set Test Variable  ${EVIDENCE_PATH}

Take Evidence
    [Arguments]  ${name}=${EMPTY}
    [Documentation]  Saves a full page screenshot in ${EVIDENCE_PATH} (created by "Define directory to save evidences").
    ...
    ...    *Input Arguments:*
    ...    | *Name* | *Description* |
    ...    | name | optional file name; default is the current time |
    ...
    ${stamp}=  Get Current Date  result_format=%d%m%y_%H%M%S
    ${file}=  Set Variable If  '${name}' == ''  ${stamp}  ${name}_${stamp}
    Run Keyword And Ignore Error  Browser.Take Screenshot  filename=${EVIDENCE_PATH}${/}${file}  fullPage=True
