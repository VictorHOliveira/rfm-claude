# rfm-claude

A Claude plugin marketplace for **Robot Framework** test automation.

| Plugin | Description |
|---|---|
| [robotframework-browser-kit](plugins/robotframework-browser-kit) | Create, run and analyse Robot Framework tests with the Browser Library (Playwright) in a layered project structure (Suites, PageObjects, high/medium/low Keywords, Data). |

## Install

### Claude app (desktop or web)

1. Open **Customize → Plugins**.
2. Choose **Add marketplace** and enter `VictorHOliveira/rfm-claude`.
3. Install **robotframework-browser-kit**.

### Claude Code

```
claude plugin marketplace add VictorHOliveira/rfm-claude
claude plugin install robotframework-browser-kit@rfm-claude
```

### Local prerequisites

The plugin's MCP server runs on your computer, so you need Python 3.10+, Node.js LTS and, in the same Python that runs your tests:

```
pip install robotframework robotframework-browser robotframework-requests robotframework-faker rf-mcp
rfbrowser init
```

See the [plugin README](plugins/robotframework-browser-kit/README.md) for details.

## Updating

New versions are published by bumping `version` in `plugins/robotframework-browser-kit/.claude-plugin/plugin.json` (and in `.claude-plugin/marketplace.json`) and pushing to `main`.

## License

[MIT](LICENSE)
