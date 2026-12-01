# Read And Follow A Flight Log — Solution

You solve this lab with `tail`, `tail -f` and `grep -c`. Keep `astrona submit --watch` running in a second terminal: it grades the lab again and again while you work and records nothing. Each check passes as you finish its task.

## Step 1: look at the starting state

Start `bash`, move into the workspace and list the files:

```sh
bash
cd ~/logs-151-010-01-01
ls
```

```text
beacon.log  flight.log
```

Check how long `flight.log` is before you print it:

```sh
wc -l flight.log
```

```text
16 flight.log
```

16 lines is short enough to read with `cat flight.log`, or page through with `less flight.log`.

## Step 2: save the last 5 lines (check `last-five`)

`tail -n 5` prints the last 5 lines. Run it alone first to see the lines:

```sh
tail -n 5 flight.log
```

```text
2026-12-01T09:09:15Z INFO  navigation: correction burn planned
2026-12-01T09:10:40Z ERROR engine: temperature high
2026-12-01T09:11:00Z INFO  engine: thrust 60%
2026-12-01T09:12:30Z INFO  engine: temperature normal
2026-12-01T09:14:00Z INFO  navigation: correction burn done
```

Then run it again and send the output into the answer file with `>`:

```sh
tail -n 5 flight.log > last-five.txt
```

`>` creates `last-five.txt` (or replaces it) and puts the output there instead of on the screen. `flight.log` does not change.

## Step 3: follow the beacon and save the code (check `docking-code`)

Follow `beacon.log` with `tail -f`. New lines appear every 3 seconds; the docking code comes about once a minute:

```sh
tail -f beacon.log
```

The output below is shortened. Your times, line numbers and code differ, because the code is new for every lab:

```text
2026-12-01T12:06:12Z INFO  beacon: signal 18 strong
2026-12-01T12:06:15Z INFO  beacon: signal 19 strong
2026-12-01T12:06:18Z INFO  beacon: DOCKING CODE: 452B37
2026-12-01T12:06:21Z INFO  beacon: signal 21 strong
```

When the line with `DOCKING CODE` appears, press Ctrl+C to stop `tail`. Save the code alone, without the words before it. Use your own code, not `452B37`:

```sh
echo 452B37 > docking-code.txt
```

## Step 4: count the error lines (check `error-count`)

`grep -c ERROR` counts the lines that contain `ERROR`, with capital letters as the log writes the level:

```sh
grep -c ERROR flight.log
```

```text
4
```

A search that ignores case gives a different number:

```sh
grep -c -i error flight.log
```

```text
5
```

The extra line is `checks: errors 0, warnings 1`, an `INFO` line that only contains the word `errors`. It is not an error. Save the count of the real `ERROR` lines:

```sh
grep -c ERROR flight.log > error-count.txt
```

## Step 5: submit

When `astrona submit --watch` shows every check passing, stop it with Ctrl+C and run `astrona submit`. This grades the lab for real, ends the attempt and removes the lab. To clean up on your own machine, remove the answer files with `rm`.

## Common pitfalls

> [!WARNING]
> - `docking-code.txt` must hold only the code. The whole line, with the time and `DOCKING CODE:`, fails the check.
> - The code is different in every lab. Copy the code from your own `beacon.log`.
> - `grep -c -i error` also counts the `INFO` line that mentions `errors`. Count `ERROR` exactly as the log writes it.
> - If `tail -f` seems to hang, it is waiting for new lines. Press Ctrl+C to stop it.
