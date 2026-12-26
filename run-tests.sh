#!/usr/bin/env bash
set -euo pipefail
ROOT="$(cd "$(dirname "$0")" && pwd)"
CRUSH_RUN="${CRUSH_RUN:-crush-run}"
CRUSH_PKG="${CRUSH_PKG:-crush-pkg}"
CAISON_REPO="${CAISON_REPO:-$ROOT/../caison}"

CAPS="$("$CRUSH_RUN" caps "$ROOT/src/caison_native.crush")"
if echo "$CAPS" | grep -qE "needs these grants to run:"; then
    echo "FAIL: caison_native.crush must require zero capabilities"
    exit 1
fi
echo "OK: caison_native.crush requires zero capabilities"
"$CRUSH_RUN" run -L "$ROOT/src" "$ROOT/tests/sections.crush" < /dev/null
"$CRUSH_RUN" run -L "$ROOT/src" --fs --fs-root "$CAISON_REPO" \
    --max-steps 50000000 "$ROOT/tests/conformance.crush" < /dev/null
(cd "$ROOT" && "$CRUSH_PKG" check)
