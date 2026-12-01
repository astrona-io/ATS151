# Read Text Files

A program on a server stopped working, and you want to know why. The answer is usually in a log file: a text file where a program writes one line for each thing it does. Linux has several commands to read such a file, and each one fits a different size of file and a different question.

## Print a whole file with cat

Start `bash` and move into the log folder of your playground:

```sh
bash
cd /srv/station/logs
```

`cat` (short for concatenate) prints the content of one or more files to the terminal. It is the quickest way to read a short file:

```sh
cat systems.log
```

```text
2026-11-30T08:00:01Z INFO  power: main bus online
2026-11-30T08:00:04Z INFO  oxygen: level 20.9%
2026-11-30T08:00:09Z WARN  water: tank 2 at 35%
2026-11-30T08:01:15Z INFO  comms: link to ground up
2026-11-30T08:02:30Z ERROR heater: zone 3 not responding
2026-11-30T08:02:31Z INFO  heater: retry zone 3
2026-11-30T08:02:40Z INFO  heater: zone 3 online
2026-11-30T08:05:00Z INFO  oxygen: level 20.8%
2026-11-30T08:07:12Z ERROR comms: packet loss 4%
2026-11-30T08:07:30Z INFO  comms: packet loss 0%
2026-11-30T08:10:00Z INFO  power: battery 98%
2026-11-30T08:12:45Z WARN  water: tank 2 at 30%
```

Each line starts with a timestamp (the date and time of the event, here in UTC, which the `Z` marks). Then comes a level, `INFO`, `WARN` or `ERROR`, that says how serious the event is. The rest of the line names the part of the system and what happened. Most log files follow a pattern like this one.

## Page through a long file with less

`cat` prints everything at once. A real log file can have thousands of lines, and they scroll past faster than you can read. A pager is a program that shows long text one screen at a time. `less` is the pager on Ubuntu:

```sh
less systems.log
```

`less` fills the terminal with the start of the file and waits for keys. Space moves one screen down and `b` one screen up. The arrow keys move one line. `/` followed by a word and Enter searches forward, and `n` jumps to the next match. `G` goes to the end of the file, `g` back to the start, and `q` quits. `less` only reads the file; it never changes it.

## Show the start or the end with head and tail

Often you need only one end of a file. `head` prints the first lines of a file, and the option `-n` sets how many:

```sh
head -n 3 systems.log
```

```text
2026-11-30T08:00:01Z INFO  power: main bus online
2026-11-30T08:00:04Z INFO  oxygen: level 20.9%
2026-11-30T08:00:09Z WARN  water: tank 2 at 35%
```

`tail` prints the last lines. A program adds new lines at the end of its log file, so the last lines are the newest events:

```sh
tail -n 2 systems.log
```

```text
2026-11-30T08:10:00Z INFO  power: battery 98%
2026-11-30T08:12:45Z WARN  water: tank 2 at 30%
```

Without `-n`, both commands print 10 lines. That is enough for a quick look at the newest events in most logs.

## Count the lines with wc

Before you open a file, it helps to know how big it is. `wc` (word count) counts the lines, words and bytes of a file. The option `-l` counts only the lines:

```sh
wc -l systems.log
```

```text
12 systems.log
```

The file has 12 lines. A log file with 12 lines is fine for `cat`; a file with 50,000 lines belongs in `less`, or in `head` and `tail`.

All the commands on this page only read the file, so there is nothing to undo.

> [!NOTE]
> `cat`, `less`, `head`, `tail` and `wc` work the same on Fedora and RHEL. There, many system programs write to the systemd journal instead of files in `/var/log`, and you read it with `journalctl`.

You can now print a short file with `cat`, page through a long one with `less`, show its first or last lines with `head` and `tail`, and count its lines with `wc -l`.

## Common pitfalls

> [!WARNING]
> - `cat` on a huge file floods the terminal. Check the size with `wc -l` first, and use `less` or `tail` for long files.
> - Press `q` to leave `less`. Ctrl+C does not close it.
> - `head` and `tail` print 10 lines without `-n`. Give `-n` when you need an exact number of lines.
