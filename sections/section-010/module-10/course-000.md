# View And Follow Text Files

Linux programs write what they do into log files, and they read their settings from configuration files. Both are plain text. Before you can search them or fix anything, you need to open them and read the part that matters.

This module shows how to print a whole file, page through a long one, show only its first or last lines, and count its lines. It also shows how to watch a log file grow while a program writes to it.

## What you will learn

After this module, you can:

- print a file with `cat` and page through a long file with `less`;
- show the first lines of a file with `head` and the last lines with `tail`;
- count the lines of a file with `wc -l`;
- follow a log file as it grows with `tail -f`, and stop it with Ctrl+C;
- count the lines that contain a word with `grep -c`.

## How the module is laid out

**Read Text Files** covers `cat`, `less`, `head`, `tail` and `wc`. **Follow A Growing Log File** covers `tail -f` and a first way to count error lines. A lab follows it, and a short summary and a knowledge check close the module.

## Before you start

You should know how to run a command with options and arguments, how to start `bash` when the terminal opens in `sh`, and how to move into a folder with `cd`.

## Your playground

Your playground is an Ubuntu 24.04 virtual machine. You are logged in as the user `student`. The folder `/srv/station/logs` holds a short log file, `systems.log`, and a small service adds a new line to the file `live.log` in the same folder every 5 seconds.

Start your playground now and keep it running while you read:

<!-- astrona:playground -->
