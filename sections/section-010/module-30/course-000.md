# Pipes And Redirection

A command prints its result on the screen, and then it is gone. To keep a result, you need it in a file. To answer a bigger question, such as "which address sent the most requests?", you need several small commands that each do one step, with the output of one going into the next.

This module shows how the shell sends output and error messages into files, and how a pipe connects commands into a pipeline. With a handful of text tools, you then count and rank the lines of a web server log.

## What you will learn

After this module, you can:

- name the three standard streams of a command: input, output and error;
- write output to a file with `>`, add to a file with `>>`, and read input from a file with `<`;
- send error messages to a file with `2>`, both streams to one file with `2>&1`, and unwanted output to `/dev/null`;
- connect commands with the pipe `|`;
- cut a field out of each line with `cut`, sort lines with `sort`, count repeated lines with `uniq -c`, and keep the top lines with `head`;
- count unique values with `sort -u` and `wc -l`.

## How the module is laid out

**Redirect Output And Errors** covers the standard streams, `>`, `>>`, `2>`, `2>&1`, `/dev/null` and `<`. **Build Pipelines** covers `|`, `cut`, `sort`, `uniq`, `head` and `wc`. A lab follows it, and a short summary and a knowledge check close the module.

## Before you start

You should know how to start `bash`, move into a folder with `cd`, and read a file with `cat`, `head` and `tail`. It helps to know that `grep` prints the lines that match a word.

## Your playground

Your playground is an Ubuntu 24.04 virtual machine. You are logged in as the user `student`. The folder `/srv/station` holds a settings file, `station.conf`, and a short web server log, `access.log`. You can read both, but you cannot change them; files you create go in your home folder.

Start your playground now and keep it running while you read:

<!-- astrona:playground -->
