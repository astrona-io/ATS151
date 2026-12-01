#!/usr/bin/env bash
# The reference solution. Runs inside the lab VM from /opt/astrona-lab, as
# the astrona user; every command the learner types runs as student.
set -euo pipefail
lab="ats-151-lab-010-01-01"
if [[ "$(cat /etc/astrona-lab 2>/dev/null)" != "$lab" ]]; then
  printf 'Refusing to run outside the lab VM %s\n' "$lab" >&2
  exit 1
fi
lab_directory="$(cd "$(dirname "$0")/.." && pwd)"
source "$lab_directory/bootstrap/helpers.sh"
workspace=/home/student/logs-151-010-01-01
student_bash "cd '$workspace' && tail -n 5 flight.log > last-five.txt"
# Wait until the beacon has written the docking code once (about every 60
# seconds). The workspace belongs to student, so read it with sudo.
timeout 100 bash -c "until sudo grep -q 'DOCKING CODE' '$workspace/beacon.log'; do sleep 2; done"
student_bash "cd '$workspace' && grep -m 1 'DOCKING CODE' beacon.log | sed 's/.*DOCKING CODE: //' > docking-code.txt"
student_bash "cd '$workspace' && grep -c ERROR flight.log > error-count.txt"
