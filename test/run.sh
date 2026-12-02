#!/bin/sh
# Loads the unpacked extension in headless Chrome, renders the fixture, and checks the DOM.
# Branded Google Chrome ignores --load-extension: point CHROME at a Chrome for Testing binary.
# --no-sandbox: Ubuntu AppArmor blocks the sandbox of downloaded Chrome builds; fine for a local fixture.
set -e
cd "$(dirname "$0")/.."
profile=$(mktemp -d)
trap 'rm -rf "$profile"' EXIT
dom=$("${CHROME:-google-chrome}" --headless=new --disable-gpu --user-data-dir="$profile" \
  --no-sandbox --load-extension="$PWD" \
  --virtual-time-budget=10000 --dump-dom "file://$PWD/test/fixture.md" 2>/dev/null)
fail() { echo "FAIL: $1"; echo "$dom" | head -c 2000; exit 1; }
echo "$dom" | grep -q '<h1>Fixture title</h1>' || fail "markdown not rendered"
echo "$dom" | grep -q '<table>' || fail "table not rendered"
echo "$dom" | grep -q 'class="mermaid"[^>]*><svg' || fail "mermaid not rendered"
echo "$dom" | grep -q 'onerror' && fail "raw HTML not sanitized"
echo PASS
