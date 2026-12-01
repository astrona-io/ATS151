# Environment Variables And PATH

Programs need a few facts about the session they run in: the home folder of the user, the shell in use, the folders to search for commands. The shell keeps these facts in variables and passes some of them to every program it starts. When a command is "not found" or a setting is gone after you log in again, the cause is almost always one of these variables.

This module shows how shell variables and environment variables work, how the shell finds a command through `PATH`, and how to make a change last with the file `~/.bashrc`.

## What you will learn

After this module, you can:

- read a variable with `echo $NAME` and `printenv NAME`;
- set a shell variable, turn it into an environment variable with `export`, and remove it with `unset`;
- explain why a child process sees exported variables only;
- read `PATH` and find where a command lives with `type`, `command -v` and `which`;
- add a folder to `PATH` without losing the folders already in it;
- make a variable last by adding it to `~/.bashrc`, load the file with `source`, and undo the change.

## How the module is laid out

**Shell And Environment Variables** covers setting, exporting and removing variables. **PATH And ~/.bashrc** covers how the shell finds commands and how to keep settings for every new shell. A lab follows it, and a short summary and a knowledge check close the module.

## Before you start

You should know how to start `bash`, move between folders with `cd`, read a file with `cat` and `tail`, and edit a file with `nano`.

## Your playground

Your playground is an Ubuntu 24.04 virtual machine. You are logged in as the user `student`. Your home folder holds a folder `station-tools` with a small script, `status`, that prints the status of the station.

Start your playground now and keep it running while you read:

<!-- astrona:playground -->
