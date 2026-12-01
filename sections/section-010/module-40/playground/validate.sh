#!/usr/bin/env bash
# Checks that the playground is ready. Grades nothing.
set -euo pipefail
test -x /home/student/station-tools/status
