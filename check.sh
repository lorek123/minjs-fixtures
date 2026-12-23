#!/usr/bin/env bash
# Scan fixtures/ with cdxgen and compare each file's purl with expected.tsv.
# Another build: CDXGEN="node /path/to/cdxgen/bin/cdxgen.js" ./check.sh
set -euo pipefail
cd "$(dirname "$0")"
OUT=$(mktemp -d); CDXGEN=${CDXGEN:-"npx -y @cdxgen/cdxgen@13.11.0"}
$CDXGEN --no-install-deps -r -o "$OUT/bom.json" fixtures > "$OUT/log.txt" 2>&1
node compare.cjs "$OUT/bom.json" | tee results.txt
