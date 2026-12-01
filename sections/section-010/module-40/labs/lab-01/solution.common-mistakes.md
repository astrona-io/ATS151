---
title: Common Mistakes
order: 1
summary: The mistakes that keep a check red in this lab, and how to fix each one.
---

# Common Mistakes

Each mistake below keeps one check red. The fix is one change.

## region-variable fails although printenv shows north-ring

You set the variable at the prompt. The check starts a new `bash`, which only reads `~/.bashrc`. Add `export STATION_REGION=north-ring` to the end of `~/.bashrc` with `nano`.

## region-variable fails with the line in ~/.bashrc

Check the spelling and that there are no spaces around `=`: `tail -n 2 ~/.bashrc`.

## tools-path fails with "lost the standard folders"

The `PATH` line has no `$PATH` in it, so it replaced the whole list. Change it to `export PATH="$PATH:$HOME/tools-151-010-04-01/bin"`.

## tools-path fails although beacon runs

You ran `bin/beacon` or `./bin/beacon` by its path. Add the folder to `PATH` in `~/.bashrc`, so a new shell finds `beacon` by its name.

## beacon-output.txt holds "unknown region"

You ran `beacon` before the shell knew the variable. Run `source ~/.bashrc`, then `beacon > beacon-output.txt` again.
