# Search Text With grep

A log file can hold thousands of lines, and a configuration folder can hold dozens of files. Reading all of it to find one failed login or one setting takes too long. `grep` reads the text for you and prints only the lines that match what you are looking for.

This module shows how to search a file and a whole folder with `grep`, how its options change the search, and how a few special signs make a search exact.

## What you will learn

After this module, you can:

- print the lines of a file that contain a word with `grep`;
- ignore case with `-i`, number the lines with `-n`, invert the match with `-v` and count the matches with `-c`;
- search every file in a folder with `-r`, and list only the file names with `-l`;
- anchor a search to the start or the end of a line with `^` and `$`;
- match any character with `.`, a set of characters with `[0-9]`, and one of several words with `-E`;
- match whole words only with `-w`, and quote a pattern that has spaces.

## How the module is laid out

**Search Files With grep** covers the search itself and the options `-i`, `-n`, `-v`, `-c`, `-r` and `-l`. **Patterns With Regular Expressions** covers `^`, `$`, `.`, `[0-9]`, `-E`, `-w` and quoting. A lab follows it, and a short summary and a knowledge check close the module.

## Before you start

You should know how to start `bash`, move into a folder with `cd` and print a file with `cat`.

## Your playground

Your playground is an Ubuntu 24.04 virtual machine. You are logged in as the user `student`. The folder `/srv/station` holds a short login log, `auth.log`, a settings file, `station.conf`, and a folder of settings files, `configs`.

Start your playground now and keep it running while you read:

<!-- astrona:playground -->
