#!/bin/bash
set -euo pipefail

python3 - <<'PY'
import json
from pathlib import Path

report = {
    "total_requests": 999,
    "unique_ips": 1,
    "top_path": "/wrong"
}
Path('/app/report.json').write_text(json.dumps(report))
print('wrote wrong report')
PY
