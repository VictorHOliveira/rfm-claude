---
name: rf-new-project
description: Creates a new Robot Framework project with the Browser Library in the layered structure (Suites, PageObjects, Resources/Keywords high-medium-low, Data, run_tests.py), or migrates an existing SeleniumLibrary project to it. Use when the user asks for a "new robot project", "create a test structure", "scaffold robot framework", "start an automation project" or "migrate from Selenium to Browser".
---

# New Robot Framework project

Load the `rf-conventions` skill first.

## Create a new project

1. Ask (only what is unclear): project name/folder, URL of the web application and, if any, base URL of the API.
2. Copy this skill's `template/` folder into the user's project folder, keeping the structure and hidden files (`.gitignore`, `Data/Media/.gitkeep`).
3. Adjust `Data/Variables/CommonVariables.robot`: `${URL_Base}`, `${URL_Api}` and the test users.
4. The example files point to https://www.saucedemo.com and https://jsonplaceholder.typicode.com. Keep them if the user wants to see the project running first; otherwise empty the PageObjects dictionaries and leave a single skeleton test case per suite.
5. If the environment is not ready, follow the `rf-setup-environment` skill.
6. Validate with a dry run: `python run_tests.py Web --dryrun` (or the robotmcp `run_test_suite` tool in `dry` mode, passing the `ROOT` variable).
7. Explain to the user in a few lines where everything lives and how to run it (`python run_tests.py`, `--headed`, `--include <tag>`).

## Migrate an existing project (SeleniumLibrary → Browser)

1. Read `Resources/Main.robot`, the keyword files and one suite before changing anything.
2. Fix broken imports first (see "Known issues" in `rf-conventions/references/structure.md`).
3. In `Main.robot`, replace `Library  SeleniumLibrary` with `Library  Browser  timeout=10s` and use `${CURDIR}` for internal imports, as in the template.
4. Rewrite the generic keywords (`Open Application`, `Close Application`, `Click`, `Write`, `Write Password`, screenshots) from `template/Resources/Keywords/kws_highlevel.robot`.
5. Convert the remaining keywords with the mapping table in `rf-conventions/references/browser-library.md`.
6. Convert fragile `xpath` locators to `id=`/`css=` when the element has stable identifiers.
7. Do a dry run, then run one suite with `--headed` and show the result to the user before migrating the rest.
8. Do not delete the user's files (e.g. `chromedriver.exe`); tell them they are no longer needed.
