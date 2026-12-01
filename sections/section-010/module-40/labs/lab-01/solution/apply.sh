#!/usr/bin/env bash
# The reference solution. Runs inside the lab VM from /opt/astrona-lab, as
# the astrona user; every command the learner types runs as student.
set -euo pipefail
lab="ats-151-lab-010-04-01"
if [[ "$(cat /etc/astrona-lab 2>/dev/null)" != "$lab" ]]; then
  printf 'Refusing to run outside the lab VM %s\n' "$lab" >&2
  exit 1
fi
lab_directory="$(cd "$(dirname "$0")/.." && pwd)"
source "$lab_directory/bootstrap/helpers.sh"
workspace=/home/student/tools-151-010-04-01
student_bash "printf '%s\\n' 'export STATION_REGION=north-ring' 'export PATH=\"\$PATH:\$HOME/tools-151-010-04-01/bin\"' >> ~/.bashrc"
sudo -u student -H bash -ic "cd '$workspace' && beacon > beacon-output.txt" 2>/dev/null
