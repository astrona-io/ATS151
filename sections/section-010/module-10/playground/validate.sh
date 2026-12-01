#!/usr/bin/env bash
# Checks that the playground is ready. Grades nothing.
set -euo pipefail
test -s /srv/station/logs/systems.log
systemctl is-active --quiet station-telemetry.service
