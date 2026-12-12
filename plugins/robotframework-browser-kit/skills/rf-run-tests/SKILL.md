---
name: rf-run-tests
description: Runs the project's Robot Framework suites (by suite, tag or TC) and analyses the output.xml results, explaining failures, likely causes and fixes. Use when the user asks to "run the tests", "run the suite", "run TC-001", "why did the test fail", "analyse the log/report", "robot results" or "flaky tests".
---

# Run and analyse tests

Load the `rf-conventions` skill first.

## Run

Tests run on the user's computer, where Python, the Browser Library and the browsers are installed. Use, in this order:

1. **A shell on the user's computer** (if available), at the project root:
   - everything: `python run_tests.py` (Web) or `python run_tests.py Api`
   - one suite: `python run_tests.py Suites/Web/WebTests01.robot`
   - one TC or tag: `python run_tests.py Web --include TC-003`
   - show the browser: add `--headed`
   - only check syntax and imports: add `--dryrun`
2. **The robotmcp `run_test_suite` tool**, with an absolute `suite_file_path` and `execution_options` containing `variables` (`ROOT:<root>`, `CURRENT_TIME:<dd-mm-yy_HH-MM-SS>`), plus `include_tags` or `tests` when relevant. The result says where the output files went (`output_files`); use that `output.xml` for the analysis.
3. If neither is available, give the user the exact command to run and ask for the `Results/<timestamp>` folder or the `output.xml`.

If the project has no `run_tests.py`, use the equivalent: `python -m robot -L trace -d Results/<ts>/logs -v ROOT:<root> -v CURRENT_TIME:<ts> <target>`.

## Analyse

1. Run this skill's `scripts/summarize_results.py <Results folder or output.xml>` with the project's Python. It prints totals, each failure with its message, the keyword chain down to the error, failure screenshots and evidence per TC.
2. Open the failure screenshots to see the page state.
3. Classify each failure:
   - **Locator** (`waiting for locator`, `strict mode violation`, `element not found`): confirm the selector with robotmcp (`execute_step` + `get_session_state`) and fix it in the PageObject, never in the suite.
   - **Assertion** (`should be`, `should contain`): say whether it looks like an application bug or outdated test data; do not "fix" the expected value without confirming with the user.
   - **Timing/flaky**: replace `Sleep` with `Wait For Elements State` or the retrying `Get ...` assertions; raise `timeout` only as a last resort.
   - **Environment** (`RF-Browser dependencies not found`, `${ROOT} not found`, failed import): follow `rf-setup-environment`.
4. After fixing, re-run only the affected TCs (`--include TC-nnn`).

## Report to the user

Short and direct: total passed/failed, one line per failure with cause and action (fixed / needs a decision), and the path to the run's `report.html` and `log.html`.
