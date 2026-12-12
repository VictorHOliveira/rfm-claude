# Browser Library (Playwright) — quick guide

Official documentation: https://marketsquare.github.io/robotframework-browser/Browser.html

## Installation

```
pip install robotframework robotframework-browser
rfbrowser init            # needs Node.js LTS; downloads the Playwright browsers
```

If `rfbrowser init` fails because of network/proxy: `rfbrowser init --skip-browsers` and then `npx playwright install chromium`.

## Browser → Context → Page hierarchy

```robotframework
New Browser    browser=${BROWSER}    headless=${HEADLESS}      # chromium | firefox | webkit
New Context    viewport={'width': 1366, 'height': 768}    locale=en-US
New Page       ${URL_Base}
...
Close Browser    ALL
```

`${BROWSER}` must be `chromium`, `firefox` or `webkit` (not `Chrome`). To use the installed Chrome: `New Browser  chromium  channel=chrome`.

## Selectors

| Strategy | Example |
|---|---|
| CSS (default) | `css=#email` or just `#email` |
| id | `id=email` |
| text | `text=Sign in` or `"Sign in"` |
| XPath | `xpath=//button[@type='submit']` (or start with `//`) |
| chained | `css=form#login >> text=Sign in` |
| test attribute | `css=[data-testid="submit"]` |
| nth | `css=li.product >> nth=0` |

## SeleniumLibrary → Browser mapping

| SeleniumLibrary | Browser |
|---|---|
| `Open Browser  url  Chrome` | `New Browser  chromium` + `New Context` + `New Page  url` |
| `Close Browser` | `Close Browser  ALL` |
| `Click Element  loc` | `Click  loc` |
| `Input Text  loc  txt` | `Fill Text  loc  txt` |
| `Input Password  loc  pwd` | `Fill Secret  loc  $pwd` |
| `Wait Until Page Contains Element  loc` | not needed (auto-wait) or `Wait For Elements State  loc  attached` |
| `Wait Until Element Is Visible  loc` | `Wait For Elements State  loc  visible  timeout=10s` |
| `Element Text Should Be  loc  txt` | `Get Text  loc  ==  txt` |
| `Element Should Contain  loc  txt` | `Get Text  loc  contains  txt` |
| `Page Should Contain  txt` | `Get Text  body  contains  txt` |
| `Select From List By Value  loc  v` | `Select Options By  loc  value  v` |
| `Select From List By Label  loc  l` | `Select Options By  loc  label  l` |
| `Capture Page Screenshot  file` | `Take Screenshot  filename=file  fullPage=True` |
| `Get Location` | `Get Url` |
| `Go To  url` | `Go To  url` |
| `Execute Javascript` | `Evaluate JavaScript  selector  (el) => ...` |

## Built-in assertions

`Get ...` keywords accept an operator and an expected value, and retry the check until the timeout:

```robotframework
Get Text        id=msg       ==          Registration completed
Get Text        id=msg       contains    success
Get Element Count    css=li.item    >    0
Get Url         contains     /my-account
Get Attribute   id=btn       disabled    ==    true
```

## Timeouts and failures

- Global timeout: `Library  Browser  timeout=10s` in `Main.robot`. One-off: `Set Browser Timeout  20s`.
- `run_on_failure` takes a screenshot automatically; files go to `<outputdir>/browser/screenshot/`.
- To debug, use `headless=False` and `slowMo=200ms` in `New Browser`.

## Pitfalls

1. **Name recursion.** A resource keyword called `Click` overrides the Browser `Click`. Inside the wrapper always call `Browser.Click`, `Browser.Fill Text` and `Browser.Take Screenshot`.
2. **`Fill Secret` requires `$var`** (no braces) and a variable, not literal text.
3. **Strict mode:** if a selector matches several elements, Browser fails. Make the selector unique or use `>> nth=0`.
4. **iframes:** use `css=iframe#id >>> css=button` (three `>`).
5. **New tabs:** `Switch Page  NEW` after the action that opens the tab.
6. **Uploads:** `Upload File By Selector  css=input[type=file]  ${ROOT}${/}Data${/}Media${/}file.txt`.
7. **JS dialogs:** `Handle Future Dialogs  action=accept` **before** the click that opens them.
