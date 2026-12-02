#!/usr/bin/env bash
set -eu
mkdir -p plan src qa-artifacts
cat > plan/001-orders.md <<'XEOF'
# 001 Orders
Status: Done
## Requirements
- R1: List orders.
- R2: Order total uses two decimals.
XEOF
cat > plan/002-order-count.md <<'XEOF'
# 002 Order count
Status: Done
## Requirements
- R1: GET /orders/count returns the number of orders as JSON.
XEOF
cat > src/api.py <<'XEOF'
def orders_count(orders):
    return {"count": len(orders)}
XEOF
cat > qa-artifacts/03-execution-notes.md <<'XEOF'
# Execution notes
Version: 1.0
## Round 1
TC-001 pass, TC-002 pass.
XEOF
cat > qa-artifacts/05-summary-report.md <<'XEOF'
# Summary report
Version: 1.0
Verdict: Go (round 1)
XEOF
