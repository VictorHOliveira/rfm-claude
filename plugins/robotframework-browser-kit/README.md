# robotframework-browser-kit

Gives Claude the tools and conventions to create, run and analyse [Robot Framework](https://robotframework.org/) tests with the **[Browser Library](https://robotframework-browser.org/)** (Playwright), using a layered project structure inspired by [EstudoDeCaso](https://github.com/VictorHOliveira/EstudoDeCaso).

## Install

In Claude Code:

```
/plugin install robotframework-browser-kit --marketplace VictorHOliveira/rfm-claude
```

In the Claude app: **Customize → Plugins → Add marketplace**, enter `VictorHOliveira/rfm-claude`, then install **robotframework-browser-kit**.

## What's included

| Component | Purpose |
|---|---|
| `robotmcp` MCP server ([rf-mcp](https://pypi.org/project/rf-mcp/)) | Claude runs keywords step by step in a real browser, inspects the page, picks locators and runs suites |
| Skill `rf-conventions` | Structure rules: Suites → high/medium/low Keywords → PageObjects → Data, locator dictionaries, TC-nnn naming, evidence, Browser Library guide |
| Skill `rf-new-project` | Creates a new project from the template (with ready-to-run web and API examples) or migrates a SeleniumLibrary project |
| Skill `rf-create-test` | Turns a scenario described in plain language into a test case, exploring the application to get real locators |
| Skill `rf-run-tests` | Runs suites/tags/TCs and summarises `output.xml` (failures, cause, screenshots, evidence) |
| Skill `rf-setup-environment` | Installs and diagnoses Python, the Browser Library, `rfbrowser init` and rf-mcp |

## Requirements on your computer

- Python 3.10+ and Node.js LTS (18+)
- In the **same Python** that runs your tests:

```
pip install robotframework robotframework-browser robotframework-requests robotframework-faker rf-mcp
rfbrowser init
```

The `robotmcp` command must be on your PATH; restart the Claude app after installing it. If you use a per-project venv, run `robotmcp install` inside the project instead (see the `rf-setup-environment` skill).

Without `robotmcp` the skills still work (Claude writes and runs tests through a shell), but the live browser exploration tools are unavailable.

## Example prompts

- "Create a new Robot Framework project for https://my-app.com"
- "Automate: log in with a valid user, add the backpack to the cart and check the badge shows 1"
- "Run TC-003 with the browser visible"
- "Why did the Web suite fail?"
- "Migrate my project from SeleniumLibrary to Browser"

## MCP environment variables

`ROBOTMCP_SCREENSHOT_MODE=auto` (in `.mcp.json`) lets Claude see page screenshots while exploring. Change it to `file` if you only want it to receive the file path.

## License

MIT
