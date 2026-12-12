---
name: rf-setup-environment
description: Sets up or diagnoses the Robot Framework + Browser Library + robotmcp (rf-mcp) MCP server environment on the user's computer. Use when the user asks to "set up the environment", "install robot framework", "install the Browser Library", "rfbrowser init", when the robotmcp server does not start or does not show up, or when a run fails because of missing dependencies.
---

# Set up the Robot Framework environment

The plugin depends on three pieces on the user's computer, **all in the same Python**:

1. Robot Framework 7+ and the project libraries (`requirements.txt`).
2. The Browser Library with its Node dependencies and the Playwright browsers (`rfbrowser init`, requires Node.js LTS).
3. `rf-mcp`, which provides the `robotmcp` command used by the plugin's MCP server. rf-mcp runs the tests in its own interpreter, so it must be installed in the same environment as the project.

## Diagnosis

If there is a shell on the user's computer, run (Windows: `python`; macOS/Linux: `python3` if `python` does not exist):

```
python --version            # needs 3.10+
node --version              # needs Node.js LTS (18+)
python -m robot --version
python -c "import Browser, sys; print('Browser OK', sys.executable)"
robotmcp doctor
```

If there is no shell, ask the user to run these commands and paste the output.

## Recommended installation

In the project folder:

```
python -m venv .venv
# Windows:      .venv\Scripts\activate
# macOS/Linux:  source .venv/bin/activate
pip install -r requirements.txt        # includes robotframework-browser and rf-mcp
rfbrowser init
```

Without `requirements.txt`: `pip install robotframework robotframework-browser robotframework-requests robotframework-faker rf-mcp`.

## Point the MCP server at the right Python

The plugin's `.mcp.json` calls `robotmcp`, which must be on the PATH the Claude app sees. Two options, in order of preference:

1. **Install rf-mcp in the user's global Python** (the same one that has the project libraries), so `robotmcp` is on the PATH. After installing, restart the Claude app.
2. **Use the project's venv**: in the project folder, run `robotmcp install`, which registers the server with that venv's Python. Explain to the user that this creates a project-level MCP configuration in addition to the plugin's.

To confirm it works: the `manage_session`, `execute_step` and `run_test_suite` tools of the `robotmcp` server should be available in the conversation.

## Common problems

| Symptom | Cause / fix |
|---|---|
| `RF-Browser dependencies not found` | `rfbrowser init` was not run in the Python in use |
| `rfbrowser init` fails downloading browsers | network/proxy: `rfbrowser init --skip-browsers` and use the installed Chrome with `New Browser  chromium  channel=chrome` |
| `robotmcp` not found | rf-mcp installed in another Python, or the app's PATH lacks the `Scripts`/`bin` folder; reinstall in the global Python or use `robotmcp install` |
| `Variable '${ROOT}' not found` | suite run without `run_tests.py`; pass `-v ROOT:<project root>` |
| `No keyword with name 'FakerLibrary...'` | missing `pip install robotframework-faker` |
| Windows `.bat` closes immediately | parentheses inside an `if (...)` block (e.g. in an `echo`) break cmd syntax; remove them |

Never install packages or change the user's environment without first telling them the command you are going to run.
