# Robot Framework test project

Layered structure: `Suites/` → `Resources/Keywords/` → `PageObjects/` → `Data/`.

## Set up the environment

```
python -m venv .venv
# Windows: .venv\Scripts\activate    |  macOS/Linux: source .venv/bin/activate
pip install -r requirements.txt
rfbrowser init
```

## Run

```
python run_tests.py              # every Web suite
python run_tests.py Api          # API suites
python run_tests.py Web --include smoke
python run_tests.py Suites/Web/WebTests01.robot --headed
python run_tests.py Web --dryrun # syntax and imports only
```

Results go to `Results/<date_time>/logs` (log.html, report.html) and evidence to `Results/<date_time>/screenshots/<TC-nnn>`.
