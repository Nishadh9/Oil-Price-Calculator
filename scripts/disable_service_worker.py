#!/usr/bin/env python3
"""Remove Flutter service worker registration from flutter_bootstrap.js."""

from __future__ import annotations

import re
import sys
from pathlib import Path


def main() -> int:
    bootstrap_file = Path(
        sys.argv[1] if len(sys.argv) > 1 else "build/web/flutter_bootstrap.js"
    )
    if not bootstrap_file.is_file():
        print(f"Missing bootstrap file: {bootstrap_file}", file=sys.stderr)
        return 1

    content = bootstrap_file.read_text(encoding="utf-8")
    updated = re.sub(
        r",?\s*serviceWorkerSettings:\s*\{[^}]*\}",
        "",
        content,
        count=1,
    )

    if updated == content:
        print("No serviceWorkerSettings block found; bootstrap left unchanged.")
    else:
        bootstrap_file.write_text(updated, encoding="utf-8")
        print(f"Disabled service worker registration in {bootstrap_file}")

    return 0


if __name__ == "__main__":
    raise SystemExit(main())
