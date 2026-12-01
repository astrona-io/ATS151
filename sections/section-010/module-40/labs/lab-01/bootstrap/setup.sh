#!/usr/bin/env bash
# Runs inside the lab VM from /opt/astrona-lab, as the astrona user.
# Builds the starting state of the lab.
set -euo pipefail
lab="ats-151-lab-010-04-01"
if [[ "$(cat /etc/astrona-lab 2>/dev/null)" != "$lab" ]]; then
  printf 'Refusing to run outside the lab VM %s\n' "$lab" >&2
  exit 1
fi
lab_directory="$(cd "$(dirname "$0")/.." && pwd)"
source "$lab_directory/bootstrap/helpers.sh"
workspace=/home/student/tools-151-010-04-01
quiet_login_message
new_workspace "$workspace"
student_file "$workspace/bin/beacon" 0755 <<'FILE'
#!/bin/sh
# Reports the beacon status.
echo "beacon online in ${STATION_REGION:-unknown region}"
FILE
