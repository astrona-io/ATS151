# Summary

Every command has three standard streams: standard input (0), where it reads text; standard output (1), where it writes its result; and standard error (2), where it writes error messages. Both output streams go to the terminal by default, and the shell can send each one somewhere else.

`>` writes standard output into a file and replaces what was in it, and `>>` adds to the end of the file. `2>` sends the error messages into a file, and `> file 2>&1` sends both streams into the same file; the order of the two signs matters. `/dev/null` throws away whatever is written to it, and `<` feeds a file to standard input.

A pipe, `|`, connects the standard output of one command to the standard input of the next, and a row of commands joined by pipes is a pipeline. Small tools each do one step. `cut -d " " -f 1` keeps the first field of each line, `sort` puts equal lines together, `uniq -c` counts each group, `sort -n -r` ranks the counts from largest to smallest, and `head` keeps the top lines. `sort -u | wc -l` counts how many different values there are.

- `>`, `>>`, `<`: output to a file, add to a file, input from a file.
- `2>`, `> file 2>&1`, `2> /dev/null`: errors to a file, both streams to one file, errors thrown away.
- `cmd1 | cmd2`: a pipeline.
- `cut -d " " -f 1 log | sort | uniq -c | sort -n -r | head -n 5`: the top five values of a field.

<!-- astrona:playground:destroy -->
