Read the Apache-style access log located at /app/access.log.

Write your result to /app/report.json.

Success criteria:
1. Create a JSON object in /app/report.json.
2. The JSON object must contain exactly these fields:
   - total_requests: the total number of log entries
   - unique_ips: the number of unique client IP addresses
   - top_path: the request path that appears most frequently in the log
3. The values must match the contents of the provided access log exactly.

Do not write any other output file for the task result.
