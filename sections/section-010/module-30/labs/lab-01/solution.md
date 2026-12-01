# Rank Web Requests And Split Error Output — Solution

You solve this lab with pipelines of `cut`, `sort`, `uniq`, `head` and `wc`, and with the redirections `2>` and `> /dev/null`. Keep `astrona submit --watch` running in a second terminal: it grades the lab again and again while you work and records nothing. Each check passes as you finish its task.

## Step 1: look at the starting state

Start `bash`, move into the workspace and look at the first lines of the log:

```sh
bash
cd ~/pipes-151-010-03-01
head -n 2 access.log
```

```text
198.51.100.23 - - [30/Nov/2026:08:00:48 +0000] "GET /docking/bay-7 HTTP/1.1" 404 710
203.0.113.200 - - [30/Nov/2026:08:01:27 +0000] "GET /telemetry HTTP/1.1" 200 988
```

The address is the first field, and a space separates the fields.

## Step 2: rank the addresses (check `top-ips`)

Cut out the addresses, sort them so equal ones are together, count each group, rank the counts from largest to smallest and keep the top five:

```sh
cut -d " " -f 1 access.log | sort | uniq -c | sort -n -r | head -n 5
```

```text
     14 203.0.113.10
     11 198.51.100.23
      9 192.0.2.44
      7 203.0.113.77
      5 198.51.100.5
```

Send the same pipeline into the answer file:

```sh
cut -d " " -f 1 access.log | sort | uniq -c | sort -n -r | head -n 5 > top-ips.txt
```

## Step 3: count the different addresses (check `ip-count`)

`sort -u` keeps one copy of each address, and `wc -l` counts the lines:

```sh
cut -d " " -f 1 access.log | sort -u | wc -l
```

```text
8
```

Save the number:

```sh
cut -d " " -f 1 access.log | sort -u | wc -l > ip-count.txt
```

## Step 4: keep only the warnings (check `warnings`)

Run the script. On the screen, its output and error lines look the same:

```sh
./check-cargo.sh
```

```text
OK    bay 1: 12 crates
WARN  bay 2: door sensor offline
OK    bay 3: 8 crates
OK    bay 4: empty
WARN  bay 5: temperature 31 C
OK    bay 6: 3 crates
```

Throw standard output away to see which lines are errors:

```sh
./check-cargo.sh > /dev/null
```

```text
WARN  bay 2: door sensor offline
WARN  bay 5: temperature 31 C
```

The `WARN` lines go to standard error. Send them into the answer file with `2>`, and throw the `OK` lines away:

```sh
./check-cargo.sh 2> warnings.txt > /dev/null
cat warnings.txt
```

```text
WARN  bay 2: door sensor offline
WARN  bay 5: temperature 31 C
```

## Step 5: submit

When `astrona submit --watch` shows every check passing, stop it with Ctrl+C and run `astrona submit`. This grades the lab for real, ends the attempt and removes the lab. To clean up on your own machine, remove the answer files with `rm`.

## Common pitfalls

> [!WARNING]
> - `uniq -c` without `sort` before it counts only addresses that are next to each other, so the top five are wrong.
> - `sort -n` without `-r` puts the smallest counts first.
> - `./check-cargo.sh > warnings.txt` saves the `OK` lines, not the warnings. Use `2>` for the error stream.
> - `grep WARN` after a pipe gets nothing, because a pipe passes only standard output.
