"""Test entry point.

Usage:
    python run_tests.py                       # Suites/Web
    python run_tests.py Api                   # Suites/Api
    python run_tests.py Suites/Web/X.robot    # a specific suite
    python run_tests.py Web --include smoke   # filter by tag
    python run_tests.py Web --headed          # show the browser
Extra arguments are passed straight to robot.
"""
import subprocess
import sys
from datetime import datetime
from pathlib import Path

ROOT = Path(__file__).resolve().parent


def resolve_target(arg: str) -> str:
    candidate = ROOT / "Suites" / arg
    if candidate.exists():
        return str(candidate)
    return str((ROOT / arg).resolve())


def main(argv: list[str]) -> int:
    target = "Web"
    extra: list[str] = []
    if argv and not argv[0].startswith("-"):
        target, argv = argv[0], argv[1:]

    headless = "True"
    for arg in argv:
        if arg == "--headed":
            headless = "False"
        else:
            extra.append(arg)

    current_time = datetime.now().strftime("%d-%m-%y_%H-%M-%S")
    output_dir = ROOT / "Results" / current_time / "logs"

    cmd = [
        sys.executable, "-m", "robot",
        "-L", "trace",
        "-d", str(output_dir),
        "-v", f"CURRENT_TIME:{current_time}",
        "-v", f"ROOT:{ROOT.as_posix()}",
        "-v", f"HEADLESS:{headless}",
        *extra,
        resolve_target(target),
    ]

    print("=" * 78)
    print(f"Session: LOCAL | {current_time}")
    print(" ".join(cmd))
    print("=" * 78)
    return subprocess.call(cmd, cwd=ROOT)


if __name__ == "__main__":
    sys.exit(main(sys.argv[1:]))
