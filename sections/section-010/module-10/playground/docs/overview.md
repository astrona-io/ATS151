# Guided Practice: Read And Follow Log Files

This is a playground, not a lab. Nothing is graded. Use it to follow the commands on the module pages.

## Starting state

The virtual machine runs Ubuntu 24.04. You are logged in as the user `student`. The folder `/srv/station/logs` holds:

- `systems.log`: a short log file with 12 lines;
- `live.log`: a log file that a small service, `station-telemetry`, adds a line to every 5 seconds.

The terminal starts in the small shell `sh`. Start `bash` first and move into the folder:

```sh
bash
cd /srv/station/logs
```

## Things to try

1. Print `systems.log` with `cat`, then open it with `less`, search for `/ERROR` and leave with `q`.
2. Show the first 3 lines with `head -n 3 systems.log` and the last 2 with `tail -n 2 systems.log`.
3. Count the lines with `wc -l systems.log`.
4. Follow the live log with `tail -f live.log`, watch a few lines arrive, and stop with Ctrl+C.
5. Count the error lines with `grep -c ERROR systems.log`, then try `grep -c error systems.log`.

## Clean up

These commands only read files, so there is nothing to undo. Leave `bash` with `exit`. The playground is removed when you finish the module.
