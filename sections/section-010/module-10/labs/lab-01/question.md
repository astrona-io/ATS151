# Read And Follow A Flight Log

The workspace `~/logs-151-010-01-01` holds `flight.log`, a finished log file, and `beacon.log`, which a running service adds a line to every 3 seconds. Every so often, the beacon writes a line with a docking code.

1. Save the last 5 lines of `flight.log` to `last-five.txt`.
2. Follow `beacon.log` until the docking code appears, and save the code alone to `docking-code.txt`.
3. Count the lines of `flight.log` that contain the log level `ERROR`, and save the number alone to `error-count.txt`.

All three files go in `~/logs-151-010-01-01`. You are done when `astrona submit --watch` shows every check passing. Do not change `flight.log` or `beacon.log`.
