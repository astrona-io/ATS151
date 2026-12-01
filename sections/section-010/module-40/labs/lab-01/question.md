# Set Up The Shell For A Station Tool

The workspace `~/tools-151-010-04-01` holds the folder `bin` with one script, `beacon`. The script prints a status line and reads the environment variable `STATION_REGION`. The folder `bin` is not in `PATH`.

1. Make every new `bash` shell have the environment variable `STATION_REGION` set to `north-ring`.
2. Make every new `bash` shell find `beacon` by its name, through `PATH`. Keep every folder that is already in `PATH`.
3. In a shell with both settings, run `beacon` by its name and save its output to `beacon-output.txt` in the workspace.

You are done when `astrona submit --watch` shows every check passing. Do not change `bin/beacon`.
