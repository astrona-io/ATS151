#!/usr/bin/env bash
# Checks that the playground is ready. Grades nothing.
set -euo pipefail
test -s /srv/station/auth.log
test -s /srv/station/configs/life-support/oxygen.conf
