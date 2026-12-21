"""Validate the printed table with two independent computations."""

from pathlib import Path
import re
import subprocess
import sys

ROOT = Path(__file__).resolve().parents[1]


def verify() -> None:
    folder = ROOT / "computations"
    source = ROOT.parent if ROOT.name == "anc" else ROOT / "paper"
    paper = (source / "sections/04-verification.tex").read_text("utf-8")
    rows = re.findall(r"(?m)^\s*(\d+)\s*&\s*(\d+\.\d{10})\s*&\s*(\d+\.\d{6})\s*\\\\", paper)
    if [n for n, _, _ in rows] != ["8", "32", "64", "128"]:
        raise SystemExit("Unexpected or incomplete finite table")

    for script, template in (
        ("finite.py", "verified {} norm floor at 10 digits {} scaled gap floor at 6 digits {}"),
        ("elimination.py", "enclosed {} norm {} scaled gap {}"),
    ):
        expected = "".join(template.format(*row) + "\n" for row in rows)
        if script == "finite.py" and expected != (folder / "expected.txt").read_text("utf-8"):
            raise SystemExit("Printed rows disagree with expected.txt")
        result = subprocess.run([sys.executable, "-I", "-B", script], cwd=folder,
                                stdout=subprocess.PIPE, stderr=subprocess.STDOUT,
                                encoding="utf-8", errors="replace")
        if result.returncode or result.stdout != expected:
            raise SystemExit(f"{script} does not confirm the printed rows\n{result.stdout[-2400:]}")
        print(result.stdout, end="")
    print("PASS two independent checks of all four printed rows")


if __name__ == "__main__":
    verify()
