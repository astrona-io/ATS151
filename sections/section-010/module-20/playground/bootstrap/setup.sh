#!/usr/bin/env bash
# Runs inside the playground VM as the astrona user (Search Text With grep). astrona copies
# only this file into the VM, so the helper functions are inlined below.
set -euo pipefail
getent passwd student >/dev/null || { printf 'The VM has no student user\n' >&2; exit 1; }

# Helper functions for the setup and solution scripts of a Linux lab.
# The scripts run inside the lab VM as the VM administrator user (astrona),
# which has passwordless sudo. The learner logs in as student, so every file
# in the workspace is written as student.

student_home=/home/student

# Run a command as student, with student's HOME.
as_student() {
  sudo -u student -H "$@"
}

# Run a bash command line as student: student_bash '<commands>'
student_bash() {
  sudo -u student -H bash -c "$1"
}

# Write standard input to a file that student owns, creating its folders:
# student_file <path> [mode]
student_file() {
  local path="$1" mode="${2:-0644}"
  as_student mkdir -p "$(dirname "$path")"
  as_student tee "$path" >/dev/null
  as_student chmod "$mode" "$path"
}

# Write standard input to a file that root owns, creating its folders:
# root_file <path> [mode]
root_file() {
  local path="$1" mode="${2:-0644}"
  sudo mkdir -p "$(dirname "$path")"
  sudo tee "$path" >/dev/null
  sudo chmod "$mode" "$path"
}

# Start a fresh, empty workspace folder that student owns: new_workspace <path>
new_workspace() {
  sudo rm -rf "$1"
  as_student mkdir -p "$1"
}

# The base image greets every login with a long message about its
# Kubernetes tools. A Linux course does not use them, so hide it.
quiet_login_message() {
  sudo chmod -x /etc/update-motd.d/99-astrona-* 2>/dev/null || true
}

# Install Ubuntu packages that are missing: ensure_packages <package>...
# apt checks every package against the signed Ubuntu 24.04 package lists.
ensure_packages() {
  local missing=() package
  for package in "$@"; do
    dpkg-query -W -f='${Status}' "$package" 2>/dev/null | grep -q 'install ok installed' ||
      missing+=("$package")
  done
  [[ ${#missing[@]} -eq 0 ]] && return 0
  sudo DEBIAN_FRONTEND=noninteractive apt-get update -qq
  sudo DEBIAN_FRONTEND=noninteractive apt-get install -y -qq "${missing[@]}" >/dev/null
}

# Make sure `man`, `apropos` and the manual pages work. Ubuntu cloud images
# can ship without manual pages; they then come back from the Ubuntu archive.
# mandb builds the index that apropos and `man -k` search.
ensure_manuals() {
  if [[ ! -f "$(man -w ls 2>/dev/null)" ]]; then
    sudo rm -f /etc/dpkg/dpkg.cfg.d/excludes
    if [[ "$(dpkg-divert --truename /usr/bin/man)" != /usr/bin/man ]]; then
      sudo rm -f /usr/bin/man
      sudo dpkg-divert --quiet --local --rename --remove /usr/bin/man
    fi
    sudo DEBIAN_FRONTEND=noninteractive apt-get update -qq
    sudo DEBIAN_FRONTEND=noninteractive apt-get install -y -qq --reinstall \
      man-db manpages less coreutils >/dev/null
  fi
  sudo mandb --quiet >/dev/null 2>&1 || true
  [[ -f "$(man -w ls)" ]]
}

# --- The playground -------------------------------------------------------
quiet_login_message
# A login log, a settings file and a folder of settings files, in /srv/station.
root_file /srv/station/auth.log <<'FILE'
Nov 30 08:01:02 starport sshd[1201]: Accepted publickey for nova from 192.0.2.10 port 50122 ssh2
Nov 30 08:03:40 starport sshd[1210]: Failed password for kai from 198.51.100.20 port 50410 ssh2
Nov 30 08:03:44 starport sshd[1210]: Failed password for kai from 198.51.100.20 port 50410 ssh2
Nov 30 08:05:12 starport sudo:     nova : TTY=pts/0 ; PWD=/home/nova ; USER=root ; COMMAND=/usr/bin/apt update
Nov 30 08:07:30 starport sshd[1230]: Failed password for invalid user admin from 203.0.113.30 port 41022 ssh2
Nov 30 08:09:01 starport CRON[1240]: pam_unix(cron:session): session opened for user root(uid=0)
Nov 30 08:11:15 starport sshd[1251]: Accepted password for kai from 198.51.100.20 port 50433 ssh2
FILE
root_file /srv/station/station.conf <<'FILE'
# Station settings
# Lines that start with # are comments.

name=starport
region=north-ring

# Logging
log_level=info
#log_level=debug
max_crew=6
FILE
printf 'name=comms\ndebug=true\n' | root_file /srv/station/configs/comms.conf
printf 'name=power\ndebug=false\n' | root_file /srv/station/configs/power.conf
printf 'name=oxygen\ndebug=true\n' | root_file /srv/station/configs/life-support/oxygen.conf
