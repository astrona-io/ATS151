#!/usr/bin/env bash
# The reference solution. Runs inside the lab VM from /opt/astrona-lab, as
# the astrona user; every command the learner types runs as student.
set -euo pipefail
lab="ats-151-lab-010-03-01"
if [[ "$(cat /etc/astrona-lab 2>/dev/null)" != "$lab" ]]; then
  printf 'Refusing to run outside the lab VM %s\n' "$lab" >&2
  exit 1
fi
lab_directory="$(cd "$(dirname "$0")/.." && pwd)"
source "$lab_directory/bootstrap/helpers.sh"
workspace=/home/student/pipes-151-010-03-01
student_bash "cd '$workspace' && cut -d ' ' -f 1 access.log | sort | uniq -c | sort -n -r | head -n 5 > top-ips.txt"
student_bash "cd '$workspace' && cut -d ' ' -f 1 access.log | sort -u | wc -l > ip-count.txt"
student_bash "cd '$workspace' && ./check-cargo.sh 2> warnings.txt > /dev/null"
