#!/usr/bin/env bash
set -euo pipefail
ROOT="$(cd "$(dirname "$0")/.." && pwd)"; KUJO_BIN="${KUJO_BIN:-$(command -v kujo)}"; cd "$ROOT"
PERPLEXITY_API_KEY=fixture-ambient "$KUJO_BIN" test-run tests/native_tests.kujo
"$KUJO_BIN" test-run tests/driver_tests.kujo
echo "Perplexity offline release gate: PASS (2 deterministic test files)"

# Missing credentials must produce a controlled failure before reading response data.
status=0
output="$(env -i KUJO_MODULE_PATH="${KUJO_MODULE_PATH:-}" "$KUJO_BIN" run --allow-env-read --allow-fs-read examples/quickstart.kujo 2>&1)" || status=$?
if [[ "$status" != 1 || "$output" != *"request failed."* ]]; then
    echo "Expected a credential-free quickstart diagnostic" >&2
    exit 1
fi
