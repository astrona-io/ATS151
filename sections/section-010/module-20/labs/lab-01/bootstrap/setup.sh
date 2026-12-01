#!/usr/bin/env bash
# Runs inside the lab VM from /opt/astrona-lab, as the astrona user.
# Builds the starting state of the lab.
set -euo pipefail
lab="ats-151-lab-010-02-01"
if [[ "$(cat /etc/astrona-lab 2>/dev/null)" != "$lab" ]]; then
  printf 'Refusing to run outside the lab VM %s\n' "$lab" >&2
  exit 1
fi
lab_directory="$(cd "$(dirname "$0")/.." && pwd)"
source "$lab_directory/bootstrap/helpers.sh"
workspace=/home/student/search-151-010-02-01
quiet_login_message
new_workspace "$workspace"
student_file "$workspace/auth.log" <<'FILE'
Dec  1 07:58:10 starport sshd[2101]: Accepted publickey for nova from 192.0.2.10 port 51000 ssh2
Dec  1 08:02:31 starport sshd[2110]: Failed password for kai from 198.51.100.23 port 52211 ssh2
Dec  1 08:02:36 starport sshd[2110]: Failed password for kai from 198.51.100.23 port 52211 ssh2
Dec  1 08:04:00 starport sudo:      kai : TTY=pts/1 ; PWD=/home/kai ; USER=root ; COMMAND=/usr/bin/systemctl restart nginx
Dec  1 08:06:45 starport sshd[2125]: Failed password for invalid user test from 203.0.113.77 port 40110 ssh2
Dec  1 08:06:49 starport sshd[2125]: Failed password for invalid user test from 203.0.113.77 port 40110 ssh2
Dec  1 08:09:12 starport sshd[2130]: Accepted password for kai from 198.51.100.23 port 52250 ssh2
Dec  1 08:12:30 starport sshd[2141]: failed password check skipped for nova (key login)
Dec  1 08:15:02 starport sshd[2150]: Failed password for root from 203.0.113.200 port 39001 ssh2
Dec  1 08:20:44 starport CRON[2160]: pam_unix(cron:session): session opened for user root(uid=0)
FILE
student_file "$workspace/station.conf" <<'FILE'
# Docking bay settings
# Edit with care: the bay controller reads this file at start.

bay=7
mode=automatic

# Doors
door_timeout=30
#door_timeout=60
pressure_check=on
FILE
printf 'name=radio\ndebug=true\n' | student_file "$workspace/configs/radio.conf"
printf 'name=engine\ndebug=false\n' | student_file "$workspace/configs/engine.conf"
printf 'name=airlock\ndebug=false\n' | student_file "$workspace/configs/airlock.conf"
printf 'name=star-tracker\ndebug=true\n' | student_file "$workspace/configs/sensors/star-tracker.conf"
