---
title: Common Mistakes
order: 1
summary: The mistakes that keep a check red in this lab, and how to fix each one.
---

# Common Mistakes

Each mistake below keeps one check red. The fix is one command.

## last-five.txt has 10 lines

`tail` without `-n` prints 10 lines. Run `tail -n 5 flight.log > last-five.txt`; `>` replaces the old file.

## last-five.txt holds the first lines

`head` prints the start of a file. The newest lines are at the end, so use `tail`.

## docking-code.txt holds the whole line

The check wants the code alone, for example `452B37`, not the time and the words `DOCKING CODE:`. Write it again with `echo <your code> > docking-code.txt`.

## docking-code.txt holds a code from somewhere else

Every lab gets its own random code. Run `tail -f beacon.log` again, wait for the `DOCKING CODE` line, and copy that code.

## error-count.txt says 5

`grep -c -i error` ignores case and also counts the line `checks: errors 0, warnings 1`. Run `grep -c ERROR flight.log > error-count.txt`.
