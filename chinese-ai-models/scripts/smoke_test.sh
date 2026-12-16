#!/usr/bin/env bash
# Run every course notebook headless with SMOKE_TEST=1 (tiny settings, CPU friendly).
# Usage: bash scripts/smoke_test.sh            (from chinese-ai-models/, venv active or at .venv)
#        bash scripts/smoke_test.sh week-2*     (only notebooks under matching folders)
set -uo pipefail
cd "$(dirname "$0")/.."
JUPYTER="jupyter"
[ -x .venv/bin/jupyter ] && JUPYTER=".venv/bin/jupyter"
OUT="$(mktemp -d)"
export SMOKE_TEST=1 TOKENIZERS_PARALLELISM=false
status=0
for nb in ${1:-week-*}/*.ipynb; do
  start=$(date +%s)
  if "$JUPYTER" nbconvert --to notebook --execute --ExecutePreprocessor.timeout=1800 \
       --output-dir "$OUT" "$nb" >"$OUT/$(basename "$nb").log" 2>&1; then
    result=PASS
  else
    result=FAIL; status=1
    tail -n 30 "$OUT/$(basename "$nb").log"
  fi
  printf '%-4s %5ss  %s\n' "$result" "$(( $(date +%s) - start ))" "$nb"
done
echo "executed copies and logs: $OUT"
exit $status
