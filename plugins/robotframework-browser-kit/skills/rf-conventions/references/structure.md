# Project structure

Based on https://github.com/VictorHOliveira/EstudoDeCaso, adapted to the Browser Library.

```
<project>/
├── run_tests.py                      # entry point: runs robot with ROOT and CURRENT_TIME
├── requirements.txt
├── Suites/
│   ├── Web/WebTests01.robot          # web test cases (high-level keywords only)
│   └── Api/ApiTests01.robot          # API test cases (RequestsLibrary)
├── PageObjects/                      # ONLY locators (*** Variables *** section)
│   ├── CommonElements.robot          # shared elements: menu, header, dict_click, dict_pages, dict_validations
│   ├── Home.robot
│   ├── RegisterUser.robot            # dict_register
│   └── Search.robot                  # dict_search
├── Resources/
│   ├── Main.robot                    # hub: Libraries + Variables + every Resource
│   ├── config_helper.py              # ROOT fallback when it does not come from the command line
│   └── Keywords/
│       ├── kws_highlevel.robot       # business steps used by the suites
│       ├── kws_mediumlevel.robot     # building blocks (e.g. fill a field with Faker data)
│       └── kws_lowlevel.robot        # Python keywords / technical utilities
├── Data/
│   ├── Variables/CommonVariables.robot   # URL_Base, BROWSER, HEADLESS, users (&{User_01})
│   └── Media/                        # files for upload, images, etc.
└── Results/<dd-mm-yy_HH-MM-SS>/
    ├── logs/                         # output.xml, log.html, report.html
    └── screenshots/<TC-nnn>/         # evidence per test case
```

## What each layer is responsible for

| Layer | May contain | Must not contain |
|---|---|---|
| `Suites/` | `*** Settings ***` with `Resource ${ROOT}/Resources/Main.robot`, Suite/Test Setup/Teardown, `*** Test Cases ***` with high-level keywords | locators, direct Browser Library calls, hard-coded test data |
| `PageObjects/` | `*** Variables ***` with scalar locators (`${signin_email_field}`) and dictionaries (`&{dict_register}`) | keywords, imports |
| `kws_highlevel` | readable business steps, navigation, login, validations, generic wrappers (`Click`, `Write`, `Write Password`), screenshots/evidence | literal locators |
| `kws_mediumlevel` | reusable blocks (`Enter Email To "${value}"`) that generate Faker data and write it to a field | business-flow logic |
| `kws_lowlevel` | technical keywords, calls to custom Python libraries | business steps |
| `Data/Variables` | URLs, browser, users, constants | locators |

## Locator dictionaries

High-level keywords resolve locators through dictionaries, one per kind of action:

| Dictionary | File | Used by |
|---|---|---|
| `&{dict_click}` | `CommonElements.robot` | `Click On "${locator}"` |
| `&{dict_pages}` | `CommonElements.robot` | `Navigate To "${page}"` |
| `&{dict_validations}` | `CommonElements.robot` | `Verify ...` |
| `&{dict_register}` | `RegisterUser.robot` | `Enter ... To "${value}"` |
| `&{dict_search}` | `Search.robot` | `Search for "${text}"`, `Choose ...` |

Rules:
- Each dictionary is defined in **a single file**. Redefining `&{dict_click}` in another page object silently replaces the previous one.
- For a new page with many elements of its own, create a new `&{dict_<page>}` in its page object and a high-level keyword that uses it.
- Keys are readable and match the text used in the suite: `Click On "Create an account"` → `Create an account=css=#SubmitCreate`.
- Prefer stable selectors: `id=`, `data-testid`, `css=`; then `text=`/`role`; `xpath=` only as a last resort.

Example:

```robotframework
*** Settings ***
Documentation  Locators of the register page

*** Variables ***
${signin_email_field}       id=email
${signin_password_field}    id=passwd
${signin_login_button}      id=SubmitLogin

&{dict_register}
...  Email=id=email_create
...  Name=id=customer_firstname
...  Surname=id=customer_lastname
...  Password=id=passwd
```

## Test cases

```robotframework
*** Settings ***
Resource        ${ROOT}/Resources/Main.robot
Suite Setup     Open Application    ${URL_Base}    ${BROWSER}
Suite Teardown  Close Application
Test Setup      Define directory to save evidences

*** Test Cases ***
TC-001: Register a new user
    [Tags]  TC-001  web  register
    Navigate To "Sign in"
    Registration form
    Click On "Register"
    Verify if page contain "My account" visible
    Take Evidence
```

- One test case = one unique `TC-nnn` tag; add area tags (`web`, `api`, `smoke`).
- Steps read like sentences. If a step needs more than one locator, create a new high-level keyword.

## Keyword documentation

```robotframework
Click On "${locator}"
    [Documentation]    Click on element identified by "locator".
    ...
    ...    *Input Arguments:*
    ...    | *Name* | *Description* |
    ...    | locator | key of dict_click with the element to click |
    ...
    Click    ${dict_click}[${locator}]
```

## Test users

In `Data/Variables/CommonVariables.robot`, with the keys `email`, `password` and `name`:

```robotframework
&{User_01}
...  email=test01@test.com
...  password=123456
...  name=TestLogin01
```

`Login As "User_01"` resolves the dictionary with `${data}=  Set Variable  ${${user}}` and uses `${data}[email]`.

## Running

`python run_tests.py [Web|Api|path/to/suite.robot] [--include TAG] [--headed] [--dryrun]`, which does:

```
robot -L trace -d Results/<timestamp>/logs -v CURRENT_TIME:<timestamp> -v ROOT:<root> -v HEADLESS:<True|False> Suites/<target>
```

## Known issues in the reference repository

If you work on the original EstudoDeCaso repository, note that:
- `Main.robot` imports `Resources/Controllers/...` and `Resources/PageObjects/...`, but the real folders are `Resources/Keywords/` and `PageObjects/`; it is also missing `/` in `${ROOT}Resources` and the `kws_mediumlevel.robot` import.
- `config_helper.py` uses `parents[2]`, which points to the folder above the project (the correct one is `parents[1]`).
- `CommonVariables.robot` defines `login`/`pass`, but `Login As` reads `email`/`password`.
- Evidence paths use `\\` (Windows only); use `${/}`.
- The project uses SeleniumLibrary; when migrating to Browser, see `browser-library.md`.
