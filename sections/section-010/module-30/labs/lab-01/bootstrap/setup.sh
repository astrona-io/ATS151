#!/usr/bin/env bash
# Runs inside the lab VM from /opt/astrona-lab, as the astrona user.
# Builds the starting state of the lab.
set -euo pipefail
lab="ats-151-lab-010-03-01"
if [[ "$(cat /etc/astrona-lab 2>/dev/null)" != "$lab" ]]; then
  printf 'Refusing to run outside the lab VM %s\n' "$lab" >&2
  exit 1
fi
lab_directory="$(cd "$(dirname "$0")/.." && pwd)"
source "$lab_directory/bootstrap/helpers.sh"
workspace=/home/student/pipes-151-010-03-01
quiet_login_message
new_workspace "$workspace"
student_file "$workspace/access.log" <<'FILE'
198.51.100.23 - - [30/Nov/2026:08:00:48 +0000] "GET /docking/bay-7 HTTP/1.1" 404 710
203.0.113.200 - - [30/Nov/2026:08:01:27 +0000] "GET /telemetry HTTP/1.1" 200 988
198.51.100.23 - - [30/Nov/2026:08:02:51 +0000] "GET /status HTTP/1.1" 404 1132
192.0.2.44 - - [30/Nov/2026:08:03:53 +0000] "GET /index.html HTTP/1.1" 404 3606
203.0.113.10 - - [30/Nov/2026:08:04:28 +0000] "GET /telemetry HTTP/1.1" 304 0
203.0.113.77 - - [30/Nov/2026:08:05:43 +0000] "GET /index.html HTTP/1.1" 200 1447
198.51.100.23 - - [30/Nov/2026:08:06:45 +0000] "GET /cargo/manifest HTTP/1.1" 200 1014
198.51.100.5 - - [30/Nov/2026:08:07:51 +0000] "GET /index.html HTTP/1.1" 200 3561
203.0.113.200 - - [30/Nov/2026:08:08:00 +0000] "GET /docking/bay-7 HTTP/1.1" 304 0
203.0.113.10 - - [30/Nov/2026:08:09:48 +0000] "GET /index.html HTTP/1.1" 200 3024
203.0.113.10 - - [30/Nov/2026:08:10:45 +0000] "GET /docking/bay-7 HTTP/1.1" 200 470
192.0.2.44 - - [30/Nov/2026:08:11:22 +0000] "GET /crew HTTP/1.1" 404 2582
192.0.2.44 - - [30/Nov/2026:08:12:59 +0000] "GET /telemetry HTTP/1.1" 200 653
203.0.113.10 - - [30/Nov/2026:08:13:17 +0000] "GET /telemetry HTTP/1.1" 200 2678
192.0.2.44 - - [30/Nov/2026:08:14:06 +0000] "GET /status HTTP/1.1" 304 0
203.0.113.77 - - [30/Nov/2026:08:15:31 +0000] "GET /index.html HTTP/1.1" 200 2757
198.51.100.23 - - [30/Nov/2026:08:16:21 +0000] "GET /crew HTTP/1.1" 304 0
198.51.100.23 - - [30/Nov/2026:08:17:02 +0000] "GET /crew HTTP/1.1" 200 1275
198.51.100.23 - - [30/Nov/2026:08:18:32 +0000] "GET /telemetry HTTP/1.1" 200 3086
203.0.113.10 - - [30/Nov/2026:08:19:47 +0000] "GET /index.html HTTP/1.1" 200 554
192.0.2.8 - - [30/Nov/2026:08:20:46 +0000] "GET /index.html HTTP/1.1" 200 2391
203.0.113.10 - - [30/Nov/2026:08:21:36 +0000] "GET /status HTTP/1.1" 200 2054
198.51.100.23 - - [30/Nov/2026:08:22:48 +0000] "GET /index.html HTTP/1.1" 200 3939
203.0.113.77 - - [30/Nov/2026:08:23:44 +0000] "GET /cargo/manifest HTTP/1.1" 200 1736
203.0.113.77 - - [30/Nov/2026:08:24:39 +0000] "GET /docking/bay-7 HTTP/1.1" 200 2607
203.0.113.10 - - [30/Nov/2026:08:25:50 +0000] "GET /index.html HTTP/1.1" 200 1207
203.0.113.10 - - [30/Nov/2026:08:26:03 +0000] "GET /cargo/manifest HTTP/1.1" 200 3234
192.0.2.44 - - [30/Nov/2026:08:27:48 +0000] "GET /telemetry HTTP/1.1" 200 492
203.0.113.77 - - [30/Nov/2026:08:28:00 +0000] "GET /docking/bay-7 HTTP/1.1" 200 511
203.0.113.10 - - [30/Nov/2026:08:29:17 +0000] "GET /index.html HTTP/1.1" 404 3719
198.51.100.23 - - [30/Nov/2026:08:30:23 +0000] "GET /cargo/manifest HTTP/1.1" 200 2678
198.51.100.5 - - [30/Nov/2026:08:31:10 +0000] "GET /index.html HTTP/1.1" 304 0
203.0.113.10 - - [30/Nov/2026:08:32:35 +0000] "GET /index.html HTTP/1.1" 404 467
198.51.100.5 - - [30/Nov/2026:08:33:02 +0000] "GET /index.html HTTP/1.1" 200 2387
192.0.2.44 - - [30/Nov/2026:08:34:47 +0000] "GET /crew HTTP/1.1" 200 1223
203.0.113.10 - - [30/Nov/2026:08:35:26 +0000] "GET /cargo/manifest HTTP/1.1" 200 3107
192.0.2.8 - - [30/Nov/2026:08:36:12 +0000] "GET /status HTTP/1.1" 200 2433
203.0.113.10 - - [30/Nov/2026:08:37:48 +0000] "GET /cargo/manifest HTTP/1.1" 200 3574
198.51.100.5 - - [30/Nov/2026:08:38:56 +0000] "GET /cargo/manifest HTTP/1.1" 200 3416
192.0.2.44 - - [30/Nov/2026:08:39:57 +0000] "GET /docking/bay-7 HTTP/1.1" 304 0
192.0.2.44 - - [30/Nov/2026:08:40:53 +0000] "GET /index.html HTTP/1.1" 404 1263
203.0.113.10 - - [30/Nov/2026:08:41:41 +0000] "GET /cargo/manifest HTTP/1.1" 200 2106
203.0.113.77 - - [30/Nov/2026:08:42:35 +0000] "GET /status HTTP/1.1" 200 3937
198.51.100.23 - - [30/Nov/2026:08:43:26 +0000] "GET /crew HTTP/1.1" 200 1511
198.51.100.23 - - [30/Nov/2026:08:44:50 +0000] "GET /cargo/manifest HTTP/1.1" 200 1158
198.51.100.23 - - [30/Nov/2026:08:45:26 +0000] "GET /crew HTTP/1.1" 200 1598
203.0.113.10 - - [30/Nov/2026:08:46:16 +0000] "GET /docking/bay-7 HTTP/1.1" 404 1607
192.0.2.8 - - [30/Nov/2026:08:47:25 +0000] "GET /cargo/manifest HTTP/1.1" 200 1917
203.0.113.77 - - [30/Nov/2026:08:48:34 +0000] "GET /telemetry HTTP/1.1" 200 759
198.51.100.99 - - [30/Nov/2026:08:49:17 +0000] "GET /cargo/manifest HTTP/1.1" 200 966
192.0.2.44 - - [30/Nov/2026:08:50:25 +0000] "GET /cargo/manifest HTTP/1.1" 200 1473
198.51.100.5 - - [30/Nov/2026:08:51:31 +0000] "GET /index.html HTTP/1.1" 200 2738
FILE
student_file "$workspace/check-cargo.sh" 0755 <<'FILE'
#!/bin/bash
# Checks the cargo bays. OK lines go to standard output, WARN lines to standard error.
echo "OK    bay 1: 12 crates"
echo "WARN  bay 2: door sensor offline" >&2
echo "OK    bay 3: 8 crates"
echo "OK    bay 4: empty"
echo "WARN  bay 5: temperature 31 C" >&2
echo "OK    bay 6: 3 crates"
FILE
