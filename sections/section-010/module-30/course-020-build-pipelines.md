# Build Pipelines

A web server is slow, and you suspect that a few addresses send far more requests than the rest. The access log has one line per request, with the address at the start. No single command answers "which addresses sent the most requests?", but five small commands joined by pipes do.

## Connect commands with a pipe

Start `bash` and move into the folder of your playground:

```sh
bash
cd /srv/station
```

Look at the first lines of the web server log. Each line is one request: the client address, the time, the request, the status code and the size of the answer:

```sh
head -n 3 access.log
```

```text
192.0.2.10 - - [30/Nov/2026:08:00:04 +0000] "GET /cargo/manifest HTTP/1.1" 200 1912
192.0.2.40 - - [30/Nov/2026:08:01:27 +0000] "GET /status HTTP/1.1" 200 2457
198.51.100.20 - - [30/Nov/2026:08:02:07 +0000] "GET /cargo/manifest HTTP/1.1" 304 0
```

A pipe, the sign `|`, connects the standard output of one command to the standard input of the next. The commands run at the same time, and no file is written in between. A row of commands joined by pipes is called a pipeline.

## Cut out one field with cut

`cut` prints one part of each line. The option `-d " "` sets the delimiter, the character that separates the fields, to a space; `-f 1` picks the first field. Pipe its output into `head` to see only the first lines:

```sh
cut -d " " -f 1 access.log | head -n 4
```

```text
192.0.2.10
192.0.2.40
198.51.100.20
198.51.100.20
```

## Sort and count with sort and uniq

`uniq -c` counts lines that repeat, but only when the same lines come right after each other. The log is in time order, so the addresses are mixed, and `uniq -c` alone counts them wrong. `sort` first puts equal lines next to each other, and then `uniq -c` counts each group and puts the number in front:

```sh
cut -d " " -f 1 access.log | sort | uniq -c
```

```text
      6 192.0.2.10
      2 192.0.2.40
      4 198.51.100.20
      1 198.51.100.9
      3 203.0.113.30
```

## Rank the results with sort -n -r and head

To rank the addresses, sort the counted lines again. `-n` compares the numbers at the start of the lines as numbers, and `-r` reverses the order, so the largest count comes first. `head` keeps the top lines:

```sh
cut -d " " -f 1 access.log | sort | uniq -c | sort -n -r | head -n 3
```

```text
      6 192.0.2.10
      4 198.51.100.20
      3 203.0.113.30
```

`192.0.2.10` sent the most requests. Each command does one step, and the pipeline answers the question.

![Diagram: the pipeline cut, sort, uniq -c, sort -n -r and head -n 3, with the data after each step, from access log lines to the top three addresses](images/pipeline.svg)

The drawing follows the data through each command of the pipeline.

## Count unique values with sort -u and wc -l

A different question is how many different addresses there are. `sort -u` sorts and keeps only one copy of each line, and `wc -l` counts the lines it gets on standard input:

```sh
cut -d " " -f 1 access.log | sort -u | wc -l
```

```text
5
```

Five different addresses sent requests. Pipelines also work with `grep`: `grep " 404 " access.log | wc -l` counts the requests that got the status code `404` (not found).

A pipeline only reads its input and prints to the screen, so nothing changes and there is nothing to undo. To keep a result, end the pipeline with `>` and a file name, and remove the file with `rm` when you no longer need it.

> [!TIP]
> **Why this matters for cloud native:** pipelines work on any command output. `kubectl get pods -A --no-headers | cut -d " " -f 1 | sort | uniq -c` counts the Pods in each namespace, and `kubectl logs <pod> | grep " 500 " | wc -l` counts failed requests of one container.

You can now connect commands with `|`, cut out a field with `cut`, count repeated lines with `sort | uniq -c`, rank them with `sort -n -r | head`, and count unique values with `sort -u | wc -l`.

## Common pitfalls

> [!WARNING]
> - `uniq -c` without `sort` before it counts only lines that are next to each other, so the same address shows up several times with small counts.
> - `sort -n` without `-r` puts the smallest count first, so `head` then shows the addresses with the fewest requests. Add `-r` for the largest first.
> - `cut -d " "` splits at every single space. A line with two spaces in a row has an empty field there, so check a few lines with `head` before you trust the field number.
> - A pipe passes only standard output. Error messages still go to the screen unless you redirect them with `2>`.
