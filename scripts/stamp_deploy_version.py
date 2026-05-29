#!/usr/bin/env python3
"""Stamp deploy metadata and patch web entry files for each release."""

from __future__ import annotations

import argparse
import json
import shutil
import sys
import time
from datetime import datetime, timedelta, timezone
from pathlib import Path

IST = timezone(timedelta(hours=5, minutes=30))
PLACEHOLDER = "__DEPLOY_ID__"


def parse_args() -> argparse.Namespace:
    parser = argparse.ArgumentParser()
    parser.add_argument("--deploy-id")
    parser.add_argument("--deployed-at-ist")
    return parser.parse_args()


def patch_bootstrap(bootstrap_file: Path, main_js_name: str) -> None:
    content = bootstrap_file.read_text(encoding="utf-8")
    updated = content.replace('"mainJsPath":"main.dart.js"', f'"mainJsPath":"{main_js_name}"')
    if '"mainJsPath":"main.dart.js' in updated:
        updated = content.replace(
            '"mainJsPath":"main.dart.js?_=',
            f'"mainJsPath":"{main_js_name}',
            1,
        )
    if updated == content:
        print(
            "Warning: mainJsPath not found in flutter_bootstrap.js; "
            "cache-bust for main.dart.js was skipped.",
            file=sys.stderr,
        )
    else:
        bootstrap_file.write_text(updated, encoding="utf-8")
        print(f"Pointed bootstrap to {main_js_name}")


def patch_index_html(index_file: Path, deploy_id: str) -> None:
    content = index_file.read_text(encoding="utf-8")
    updated = (
        content.replace(f'content="{PLACEHOLDER}"', f'content="{deploy_id}"')
        .replace(f"var EMBEDDED_DEPLOY = '{PLACEHOLDER}';", f"var EMBEDDED_DEPLOY = '{deploy_id}';")
        .replace(f"manifest.json?v={PLACEHOLDER}", f"manifest.json?v={deploy_id}")
    )
    if PLACEHOLDER in updated:
        print(f"Warning: deploy placeholder still present in {index_file}", file=sys.stderr)
    index_file.write_text(updated, encoding="utf-8")
    print(f"Stamped deploy id into {index_file}")


def patch_manifest(manifest_file: Path, deploy_id: str) -> None:
    data = json.loads(manifest_file.read_text(encoding="utf-8"))
    data["start_url"] = f"/?d={deploy_id}"
    data["id"] = f"oil-pnl-{deploy_id}"
    manifest_file.write_text(
        json.dumps(data, indent=4, ensure_ascii=True) + "\n",
        encoding="utf-8",
    )
    print(f"Updated PWA start_url in {manifest_file}")


def publish_unique_main_bundle(web_dir: Path, deploy_id: str) -> str:
    source = web_dir / "main.dart.js"
    if not source.is_file():
        print(f"Missing main bundle: {source}", file=sys.stderr)
        sys.exit(1)

    main_js_name = f"main.{deploy_id}.dart.js"
    target = web_dir / main_js_name
    shutil.copy2(source, target)
    print(f"Published unique bundle {main_js_name}")
    return main_js_name


def main() -> int:
    args = parse_args()
    root = Path(__file__).resolve().parent.parent
    web_dir = root / "build/web"
    version_file = web_dir / "version.json"
    bootstrap_file = web_dir / "flutter_bootstrap.js"
    index_file = web_dir / "index.html"
    manifest_file = web_dir / "manifest.json"

    if not version_file.is_file():
        print(f"Missing version file: {version_file}", file=sys.stderr)
        return 1

    deploy_id = args.deploy_id or str(int(time.time()))
    deployed_at_ist = args.deployed_at_ist or datetime.now(IST).strftime(
        "%d %b %Y, %I:%M %p IST"
    )

    data = json.loads(version_file.read_text(encoding="utf-8"))
    data["deploy_id"] = deploy_id
    data["deployed_at_ist"] = deployed_at_ist
    version_file.write_text(
        json.dumps(data, separators=(",", ":"), ensure_ascii=True) + "\n",
        encoding="utf-8",
    )
    print(f"Stamped deploy_id={deploy_id} deployed_at_ist={deployed_at_ist}")

    main_js_name = publish_unique_main_bundle(web_dir, deploy_id)

    if bootstrap_file.is_file():
        patch_bootstrap(bootstrap_file, main_js_name)
    else:
        print(f"Missing bootstrap file: {bootstrap_file}", file=sys.stderr)
        return 1

    if index_file.is_file():
        patch_index_html(index_file, deploy_id)
    else:
        print(f"Missing index file: {index_file}", file=sys.stderr)
        return 1

    if manifest_file.is_file():
        patch_manifest(manifest_file, deploy_id)

    return 0


if __name__ == "__main__":
    raise SystemExit(main())
