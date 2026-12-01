#!/usr/bin/env bash
# Runs inside the lab VM from /opt/astrona-lab, as the astrona user.
# Builds the starting state of the lab.
set -euo pipefail
lab="ats-151-lab-010-01-01"
if [[ "$(cat /etc/astrona-lab 2>/dev/null)" != "$lab" ]]; then
  printf 'Refusing to run outside the lab VM %s\n' "$lab" >&2
  exit 1
fi
lab_directory="$(cd "$(dirname "$0")/.." && pwd)"
source "$lab_directory/bootstrap/helpers.sh"
workspace=/home/student/logs-151-010-01-01
quiet_login_message
new_workspace "$workspace"
student_file "$workspace/flight.log" <<'FILE'
2026-12-01T09:00:00Z INFO  navigation: course locked
2026-12-01T09:00:05Z INFO  engine: thrust 100%
2026-12-01T09:01:10Z ERROR sensor: star tracker 2 timeout
2026-12-01T09:01:12Z INFO  sensor: star tracker 2 restarted
2026-12-01T09:02:00Z INFO  checks: errors 0, warnings 1
2026-12-01T09:03:30Z WARN  fuel: line pressure low
2026-12-01T09:04:45Z ERROR fuel: valve 7 stuck
2026-12-01T09:04:50Z INFO  fuel: valve 7 reset
2026-12-01T09:06:00Z INFO  engine: thrust 80%
2026-12-01T09:07:20Z ERROR radio: antenna B no signal
2026-12-01T09:08:00Z INFO  radio: switched to antenna A
2026-12-01T09:09:15Z INFO  navigation: correction burn planned
2026-12-01T09:10:40Z ERROR engine: temperature high
2026-12-01T09:11:00Z INFO  engine: thrust 60%
2026-12-01T09:12:30Z INFO  engine: temperature normal
2026-12-01T09:14:00Z INFO  navigation: correction burn done
FILE
# The docking code: random for each lab, readable only by root.
sudo mkdir -p /var/lib/lab-beacon
sudo chmod 0700 /var/lib/lab-beacon
python3 -c 'import secrets; print(secrets.token_hex(3).upper())' | root_file /var/lib/lab-beacon/docking-code 0600
student_file "$workspace/beacon.log" </dev/null
# The beacon service adds a line to beacon.log every 3 seconds.
root_file /usr/local/bin/lab-beacon 0755 <<'FILE'
#!/bin/bash
# Lab beacon: adds a line to beacon.log every 3 seconds. Every 20th line
# holds the docking code, which only root can read in its own file.
log=/home/student/logs-151-010-01-01/beacon.log
code="$(cat /var/lib/lab-beacon/docking-code)"
line=0
while true; do
  line=$((line + 1))
  if (( line % 20 == 0 )); then
    printf '%s INFO  beacon: DOCKING CODE: %s\n' "$(date -u +%FT%TZ)" "$code" >> "$log"
  else
    printf '%s INFO  beacon: signal %d strong\n' "$(date -u +%FT%TZ)" "$line" >> "$log"
  fi
  sleep 3
done
FILE
root_file /etc/systemd/system/lab-beacon.service <<'FILE'
[Unit]
Description=Lab beacon that writes to beacon.log

[Service]
ExecStart=/usr/local/bin/lab-beacon
Restart=always

[Install]
WantedBy=multi-user.target
FILE
sudo systemctl daemon-reload
sudo systemctl enable --now lab-beacon.service
