# Follow A Growing Log File

A program is running right now, and you want to see what it writes while it works, for example while you restart it or send it a request. Running `tail` again and again is slow, and you miss lines in between. `tail` has an option that keeps the file open and prints each new line the moment it arrives.

## Follow a file with tail -f

Start `bash` and move into the log folder of your playground:

```sh
bash
cd /srv/station/logs
```

On your playground, a small service adds one line to `live.log` every 5 seconds. The option `-f` (follow) tells `tail` not to stop at the end of the file, but to wait and print new lines as they are added:

```sh
tail -f live.log
```

```text
2026-12-01T12:02:24Z INFO  telemetry: sample 1
2026-12-01T12:02:29Z INFO  telemetry: sample 2
2026-12-01T12:02:34Z INFO  telemetry: sample 3
2026-12-01T12:02:39Z INFO  telemetry: sample 4
2026-12-01T12:02:44Z INFO  telemetry: sample 5
```

`tail` first prints the last lines of the file, at most 10. Then the prompt does not come back: `tail` waits, and a new line appears every 5 seconds. Your times and sample numbers differ, because the service started when your playground started.

![Diagram: a service appends lines to the end of live.log, and tail -f prints each new line in the terminal until Ctrl+C stops it](images/tail-follow.svg)

The drawing shows a program adding lines to the end of the file while `tail -f` prints each one.

## Stop following with Ctrl+C

`tail -f` runs until you stop it. Press Ctrl+C (hold the Ctrl key and press `c`). Ctrl+C sends an interrupt signal to the program in the foreground, and `tail` ends. The prompt comes back, and the file stays as it was: `tail` only reads it.

You can combine `-n` and `-f`. `tail -n 3 -f live.log` starts with the last 3 lines and then follows the file. `tail -n 0 -f live.log` prints only lines that arrive after you start it, which is handy when you want to see what one action adds to a log.

## Count the error lines with grep -c

Reading tells you what happened; counting tells you how often. A quick first question for any log is "how many errors are in it?". The command `grep` searches a file for a word and prints the lines that contain it. The option `-c` (count) prints only the number of those lines:

```sh
grep -c ERROR systems.log
```

```text
2
```

Two lines of `systems.log` contain the word `ERROR`. `grep` is case-sensitive: it treats capital and small letters as different. Search for the word in small letters and nothing matches:

```sh
grep -c error systems.log
```

```text
0
```

Log levels are usually written in capital letters, so search for them exactly as the log writes them. `grep` has many more options for searching text, and this is only a first use of it.

Nothing on this page changed a file, so there is nothing to undo.

> [!TIP]
> **Why this matters for Cloud Native:** `kubectl logs -f <pod>` follows the log of a container the same way `tail -f` follows a file, `docker logs -f` does it for a container on one machine, and `journalctl -f` does it for the systemd journal. Ctrl+C stops all of them.

You can now follow a log file as it grows with `tail -f`, stop it with Ctrl+C, and count the lines that contain a word with `grep -c`.

## Common pitfalls

> [!WARNING]
> - `tail -f` never ends on its own. If the prompt does not come back, `tail` is still following: press Ctrl+C.
> - Ctrl+C stops `tail`, not the program that writes the log. The service keeps running.
> - `grep -c error` finds nothing in a log that writes `ERROR`. Match the case of the log, or the count is wrong.
> - `grep -c` counts lines, not words. A line with the word twice counts once.
