"""Compile the owner modules and verify their axiom dependencies."""

from pathlib import Path
import subprocess
import sys


def main() -> None:
    root = Path(__file__).resolve().parent
    package = "LeanTunnelingDerivation"
    modules = {package} | {
        ".".join(source.relative_to(root).with_suffix("").parts)
        for source in (root / package).rglob("*.lean")
    }
    lake = ["lake", *sys.argv[1:]]
    subprocess.run([*lake, "build", *sorted(modules)], cwd=root, check=True)
    result = subprocess.run(
        [*lake, "env", "lean", "-DwarningAsError=true", "Audit.lean"],
        cwd=root,
        encoding="utf-8",
        stdout=subprocess.PIPE,
        stderr=subprocess.STDOUT,
    )
    audit = result.stdout
    print(audit, end="")
    result.check_returncode()
    audited = {
        line.split()[-1]
        for line in audit.splitlines()
        if "TUNNELING_AUDITED_MODULE " in line
    }
    if audited != modules or "TUNNELING_ENVIRONMENT_AUDIT_PASS" not in audit:
        raise SystemExit(f"Incomplete declaration coverage: {sorted(modules ^ audited)}")


if __name__ == "__main__":
    main()
