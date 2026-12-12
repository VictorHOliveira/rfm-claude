"""Summarizes a Robot Framework output.xml: statistics, failures and evidence.

Usage:
    python summarize_results.py <output.xml | Results/<timestamp> folder | Results folder>

With the Results folder, the most recent run is used.
"""
import re
import sys
from pathlib import Path

from robot.api import ExecutionResult, ResultVisitor


def find_output(arg: str) -> Path:
    path = Path(arg)
    if path.is_file():
        return path
    candidates = sorted(path.rglob("output.xml"), key=lambda p: p.stat().st_mtime)
    if not candidates:
        sys.exit(f"No output.xml found in {path}")
    return candidates[-1]


class FailureCollector(ResultVisitor):
    def __init__(self):
        self.failures = []

    def visit_test(self, test):
        if test.status != "FAIL":
            return
        chain = []
        screenshots = []

        def walk(body, depth=0):
            for item in body:
                status = getattr(item, "status", None)
                name = getattr(item, "name", None) or getattr(item, "type", "")
                if status == "FAIL" and name:
                    chain.append("  " * depth + str(name))
                for msg in getattr(item, "messages", []) or []:
                    for src in re.findall(r'src="([^"]+\.png)"', msg.message or ""):
                        screenshots.append(src)
                if hasattr(item, "body") and status == "FAIL":
                    walk(item.body, depth + 1)

        walk(test.body)
        if test.setup and test.setup.status == "FAIL":
            chain.insert(0, f"[Setup] {test.setup.name}")
        self.failures.append(
            {
                "name": test.longname,
                "tags": ", ".join(test.tags),
                "message": test.message,
                "chain": chain,
                "screenshots": screenshots,
                "elapsed": test.elapsed_time.total_seconds(),
            }
        )


def main() -> None:
    if len(sys.argv) != 2:
        sys.exit(__doc__)
    output = find_output(sys.argv[1])
    result = ExecutionResult(str(output))
    stats = result.statistics.total
    print(f"File: {output}")
    print(f"Total: {stats.total} | Passed: {stats.passed} | Failed: {stats.failed} | Skipped: {stats.skipped}")
    print(f"Duration: {result.suite.elapsed_time}")

    collector = FailureCollector()
    result.visit(collector)
    for i, f in enumerate(collector.failures, 1):
        print("\n" + "=" * 78)
        print(f"FAILURE {i}: {f['name']}  [{f['tags']}]  ({f['elapsed']:.1f}s)")
        print(f"Message: {f['message']}")
        if f["chain"]:
            print("Keyword chain to the error:")
            print("\n".join("  " + c for c in f["chain"]))
        for s in f["screenshots"]:
            print(f"Screenshot: {(output.parent / s).resolve()}")

    evidence_root = output.parent.parent / "screenshots"
    if evidence_root.is_dir():
        print("\nEvidence:")
        for folder in sorted(p for p in evidence_root.iterdir() if p.is_dir()):
            print(f"  {folder.name}: {len(list(folder.glob('*.png')))} image(s) in {folder}")


if __name__ == "__main__":
    main()
