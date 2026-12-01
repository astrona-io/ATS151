# Summary

Linux keeps logs and settings in plain text files, and a few small commands read them. `cat` prints a whole file, which suits short files. `less` shows a long file one screen at a time: Space moves down, `/` searches, `G` jumps to the end and `q` quits.

Often only one end of a file matters. `head -n 3` prints the first 3 lines, and `tail -n 3` prints the last 3, which in a log file are the newest events. Without `-n`, both print 10 lines. `wc -l` counts the lines of a file, so you know how big it is before you open it.

A running program adds lines to the end of its log. `tail -f` prints the last lines of the file and then waits and prints each new line as it arrives, until Ctrl+C stops it. Stopping `tail` does not stop the program that writes the log.

To count how often something happened, `grep -c <word>` prints the number of lines that contain the word. The search is case-sensitive, so `ERROR` and `error` are different words.

- `cat <file>`, `less <file>`: print or page through a file.
- `head -n <N> <file>`, `tail -n <N> <file>`: the first or last N lines.
- `wc -l <file>`: count the lines.
- `tail -f <file>`: follow a growing file; Ctrl+C stops it.
- `grep -c <word> <file>`: count the lines that contain a word.

<!-- astrona:playground:destroy -->
