#!/usr/bin/env bash
# The reference solution. Runs inside the lab VM from /opt/astrona-lab, as
# the astrona user; every command the learner types runs as student.
set -euo pipefail
lab="ats-151-lab-010-02-01"
if [[ "$(cat /etc/astrona-lab 2>/dev/null)" != "$lab" ]]; then
  printf 'Refusing to run outside the lab VM %s\n' "$lab" >&2
  exit 1
fi
lab_directory="$(cd "$(dirname "$0")/.." && pwd)"
source "$lab_directory/bootstrap/helpers.sh"
workspace=/home/student/search-151-010-02-01
student_bash "cd '$workspace' && grep 'Failed password' auth.log > failed-logins.txt"
student_bash "cd '$workspace' && grep -r -l debug=true configs > config-files.txt"
student_bash "cd '$workspace' && grep -v -e '^#' -e '^\$' station.conf > active-settings.txt"
