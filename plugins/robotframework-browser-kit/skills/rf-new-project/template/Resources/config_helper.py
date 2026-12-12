"""Fallback for ${ROOT}.

run_tests.py passes ROOT with `-v ROOT:...` (command-line variables win).
When a suite is run some other way (IDE, MCP), this file provides the
project root: <project>/Resources/config_helper.py -> parents[1] = <project>.
"""
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1].as_posix()
CURRENT_TIME = "manual"
HEADLESS = True
