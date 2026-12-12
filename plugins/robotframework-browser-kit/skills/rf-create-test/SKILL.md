---
name: rf-create-test
description: Writes new Robot Framework test cases (web with the Browser Library or API with RequestsLibrary) from a natural-language description, exploring the real application to get locators and putting each part in the right project layer. Use when the user asks to "create a test", "automate this scenario", "write the test case", "new TC", "add a page object" or describes a flow to test.
---

# Create a test case

Load the `rf-conventions` skill first and read both of its references.

## 1. Understand the scenario

- Confirm the flow (steps and expected result), the URL and the data (user, values). Ask only for what is missing.
- Read the project: `Resources/Main.robot`, `kws_highlevel.robot`, `kws_mediumlevel.robot`, the PageObjects and the existing suites. **Reuse** keywords and locators that already exist; do not create duplicates.
- Pick the next free ID (`TC-nnn`) by searching the existing tags in the suites.

## 2. Explore the application and get locators (web)

Use the `robotmcp` MCP server to run the flow for real before writing the file:

1. `manage_session` to start a session with the `Browser` and `BuiltIn` libraries.
2. `execute_step` step by step: `New Browser  chromium  headless=False`, `New Context`, `New Page  <url>`, then each action.
3. `get_session_state` to see the page DOM/state and `get_locator_guidance` to choose Browser selectors. Use `visual_check` when you need to see the screen.
4. Prefer `id=`, `css=[data-testid=...]`, `css=` and `text=`; use `xpath=` only when there is no alternative. Confirm each selector is unique (strict mode).
5. Validate each assertion with `Get Text ... ==` / `contains` in the same session.

If robotmcp is not available, ask the user for the relevant HTML or selectors, or follow `rf-setup-environment`. Do not invent locators: mark the ones you could not confirm with `# TODO confirm locator` and tell the user.

## 3. Write into the right layers

1. **PageObjects:** add the locators to the right dictionary (`dict_click`, `dict_validations`, `dict_register`, `dict_search`, `dict_pages`) or create `PageObjects/<Page>.robot` with `&{dict_<page>}` and register it in `Resources/Main.robot`.
2. **kws_mediumlevel:** reusable building blocks with Faker (`Enter <Field> To "${value}"`).
3. **kws_highlevel:** business steps with embedded arguments, `*Input Arguments:*` documentation and locators only through dictionaries.
4. **Data/Variables:** new users/data (`&{User_nn}` with `email`, `password`, `name`).
5. **Suite:** in `Suites/Web/` or `Suites/Api/`, named `TC-nnn: <description>`, `[Tags]  TC-nnn  <area>`, high-level keywords only, `Take Evidence` at the important points.

For APIs: `Create Session` in the Suite Setup, `GET On Session`/`POST On Session` with `expected_status`, and `Get Response Json` (low level) to read the body.

## 4. Validate

1. Dry run: robotmcp `run_test_suite` with `mode="dry"` and `execution_options={"variables": ["ROOT:<project root>"]}`, or `python run_tests.py <suite> --dryrun` in a shell on the user's computer.
2. Real run of the new test: `python run_tests.py <suite> --include TC-nnn` (or `run_test_suite` with `mode="full"` and `include_tags`).
3. If it fails, follow the `rf-run-tests` skill to analyse and fix it.
4. Finish with a short summary: files changed, new keywords and the run result.
