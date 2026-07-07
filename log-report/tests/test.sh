#!/bin/bash
set -euo pipefail

mkdir -p /logs/verifier

set +e
python3 -m pytest /tests/test_outputs.py -rA
status=$?
set -e

if [ "$status" -eq 0 ]; then
  echo 1 > /logs/verifier/reward.txt
else
  echo 0 > /logs/verifier/reward.txt
fi

cat > /logs/verifier/ctrf.json <<EOF
{
  "results": {
    "toolName": "pytest",
    "success": $( [ "$status" -eq 0 ] && echo true || echo false ),
    "summary": {
      "tests": 1,
      "passed": $( [ "$status" -eq 0 ] && echo 1 || echo 0 ),
      "failed": $( [ "$status" -eq 0 ] && echo 0 || echo 1 ),
      "skipped": 0
    }
  }
}
EOF

exit "$status"
