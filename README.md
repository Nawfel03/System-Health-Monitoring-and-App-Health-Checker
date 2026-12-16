# Linux System & Application Health Monitoring Scripts

Lightweight Bash automation scripts for monitoring Linux host resources and verifying web application uptime using standard system utilities.

## 1. System Health Monitoring (`system_health.sh`)

Monitors CPU usage, memory usage, root disk utilization, and active process counts against configurable thresholds (`80%` resource usage, `300` processes), logging baseline metrics and `ALERT:` warnings to `system_health.log`.

### Usage

    chmod +x system_health.sh
    ./system_health.sh

### Sample Output

    === System Health Check [2026-12-16 06:20:03] ===
    CPU Usage: 3% | Memory Usage: 8% | Disk Usage: 1% | Processes: 29

---

## 2. Application Health Checker (`app_health_checker.sh`)

Checks web application availability using `curl` HTTP status codes (`200–299` = `UP`, all other codes/timeouts = `DOWN`) and logs timestamped results to `app_health.log`.

### Usage

    chmod +x app_health_checker.sh
    ./app_health_checker.sh https://www.google.com

### Sample Output

    [2026-12-16 06:32:40] UP   | https://www.google.com is functioning properly (HTTP Status: 200)
    [2026-12-16 06:33:21] DOWN | https://www.google.com/non-existing-page is unavailable or returning an error (HTTP Status: 404)
