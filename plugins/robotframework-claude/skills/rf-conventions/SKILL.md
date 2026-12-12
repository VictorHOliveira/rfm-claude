---
name: rf-conventions
description: Robot Framework project conventions with the Browser Library (layered structure Suites / PageObjects / Keywords high-medium-low / Data). Use whenever you read, write, review or refactor .robot files, keywords, page objects or test suites, or when the user mentions "robot framework", "robotframework", "robot test", "keyword", "page object", "Browser Library" or "rfbrowser".
---

# Robot Framework project conventions

Apply these rules to all Robot Framework code you write or change. Before writing code, read:

- `references/structure.md` — folders, what each layer is responsible for, mandatory names and patterns.
- `references/browser-library.md` — how to use the Browser Library (Playwright) and its known pitfalls.

## Core rules (summary)

1. **Respect the layers.** Suites only call high-level keywords. High-level keywords compose medium-level keywords and the generic wrappers (`Click`, `Write`). Locators live only in `PageObjects/`. Data lives only in `Data/`.
2. **Everything is imported by `Resources/Main.robot`.** Every new PageObjects, Keywords or Data file is registered there (using `${CURDIR}`). Suites and keyword files import only `Resource  ${ROOT}/Resources/Main.robot`; PageObjects and Data import nothing (they only have `*** Variables ***`).
3. **`${ROOT}` comes from the command line** (`-v ROOT:<root>`), set by `run_tests.py`. Never hard-code absolute paths; use `${ROOT}` and `${/}`.
4. **Test cases:** name `TC-<nnn>: <description>` and tag `TC-<nnn>` (the tag names the evidence folder).
5. **Keywords with embedded, quoted arguments:** `Click On "${locator}"`, `Search for "${text}"`, `Login As "${user}"`. The embedded value is the key of a locator dictionary (`${dict_click}[${locator}]`).
6. **Keyword documentation** uses the `*Input Arguments:*` table (see `references/structure.md`).
7. **Never redefine a keyword with the name of a Browser Library keyword without qualifying it.** Inside the `Click` wrapper, call `Browser.Click`; inside `Write`, call `Browser.Fill Text`. A resource keyword with the same name takes precedence, so calling `Click` inside `Click` recurses forever.
8. **Fake data** with `FakerLibrary` in the medium layer, stored with `Set Test Variable` for later validation.
9. **Passwords and secrets** with `Fill Secret` and the `$variable` syntax (no braces), never in logs.
10. **Write keyword and variable names in English.** Documentation and comments follow the language already used in the file.

When you find existing code that breaks these rules, follow the file's own pattern for small changes and suggest the fix to the user instead of refactoring unasked.
