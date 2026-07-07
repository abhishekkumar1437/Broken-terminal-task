import json
from collections import Counter
from pathlib import Path


def _expected_summary():
    paths = Counter()
    ips = set()
    total = 0

    with open("/app/access.log") as handle:
        for raw_line in handle:
            line = raw_line.strip()
            if not line:
                continue
            total += 1
            ips.add(line.split()[0])
            if '"GET ' in line or '"POST ' in line or '"PUT ' in line or '"DELETE ' in line or '"HEAD ' in line or '"PATCH ' in line:
                import re
                match = re.search(r'"(?:GET|POST|PUT|DELETE|HEAD|PATCH) (\S+) ', line)
                if match:
                    paths[match.group(1)] += 1

    return {
        "total_requests": total,
        "unique_ips": len(ips),
        "top_path": paths.most_common(1)[0][0],
    }


def test_report_matches_expected_summary():
    report_path = Path("/app/report.json")
    assert report_path.exists(), "no report.json found"

    report = json.loads(report_path.read_text())
    expected = _expected_summary()

    assert report == expected, f"unexpected report contents: expected {expected}, got {report}"
