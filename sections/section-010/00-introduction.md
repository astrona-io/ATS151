# Text, Pipes And The Environment

Linux keeps almost everything as plain text: log files, configuration files and the output of every command. To find a problem on a server, you read text, search it and count things in it. This section teaches the commands that do that work, and the shell settings that decide which commands you can run.

The section starts with reading files. You print a whole file with `cat`, page through a long one with `less`, and show only the start or the end with `head` and `tail`. You also follow a log file while a program writes to it, with `tail -f`.

Next, you search text with `grep`. It prints only the lines that match a word or a pattern, and its options ignore case, number the lines, invert the match, count the matches and search whole folders. A few regular expression signs, such as `^` for the start of a line, make the searches exact.

Then you connect commands. Redirection sends the output of a command into a file, and a pipe sends it into the next command. With `cut`, `sort`, `uniq`, `head` and `wc` you build a short pipeline that answers a real question, such as which addresses sent the most requests to a web server.

Last, you meet the environment of the shell. Environment variables such as `HOME` and `PATH` pass settings to every program you start, and `PATH` decides where the shell looks for commands. You learn to set a variable, add a folder to `PATH` and keep both in `~/.bashrc`.

## What you will learn

When you finish this section, you will be able to:

- Read a text file with `cat`, `less`, `head` and `tail`, count its lines with `wc`, and follow a growing log file with `tail -f`.
- Search files and folders with `grep` and its options `-i`, `-n`, `-v`, `-c`, `-r`, `-l` and `-w`, and with simple regular expressions.
- Send output and error messages to files with `>`, `>>`, `2>` and `2>&1`, and throw output away with `/dev/null`.
- Build pipelines with `|`, `cut`, `sort`, `uniq`, `head` and `wc`.
- Set, export and remove environment variables, add a folder to `PATH`, and keep both in `~/.bashrc`.
