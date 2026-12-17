#!/usr/bin/env bash
# Checks the profile README; CI runs this on every PR.
set -euo pipefail
cd "$(dirname "$0")/.."
python3 - <<'EOF'
import re
from pathlib import Path

text = Path("README.md").read_text()
links = re.findall(r"\[[^\]]+\]\(([^)]+)\)", text)
bad = [url for url in links if not url.startswith("https://")]
if bad:
    raise SystemExit(f"non-https or malformed link(s): {bad}")
bullets = [line for line in text.splitlines() if line.startswith("- **[")]
if not bullets:
    raise SystemExit("no project bullets found")
for line in bullets:
    if not re.match(r"^- \*\*\[[^\]]+\]\(https://github\.com/[^)]+\)\*\*", line):
        raise SystemExit(f"bad project bullet: {line[:80]}")
print(f"README ok: {len(bullets)} project bullets, {len(links)} links")
EOF
if [ -f ../KennedyJohnson.github.io/scripts/check_sync.py ]; then
  python3 ../KennedyJohnson.github.io/scripts/check_sync.py --profile README.md --offline
fi
