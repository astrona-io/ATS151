---
title: Common Mistakes
order: 1
summary: The mistakes that keep a check red in this lab, and how to fix each one.
---

# Common Mistakes

Each mistake below keeps one check red. The fix is one command.

## failed-logins.txt has six lines

`grep -i` ignores case, so it also matches `failed password check skipped for nova`. Run `grep "Failed password" auth.log > failed-logins.txt` without `-i`.

## failed-logins.txt has the failed and the good logins

`grep password` matches `Accepted password` too. Search for the whole text `"Failed password"`, in quotes.

## config-files.txt misses star-tracker.conf

That file is in `configs/sensors`. A search without `-r` does not look inside folders. Run `grep -r -l debug=true configs > config-files.txt`.

## config-files.txt holds lines such as configs/radio.conf:debug=true

Without `-l`, `grep -r` prints the matching lines. Add `-l` to print only the file names.

## active-settings.txt has empty lines or #door_timeout=60

Both patterns are needed: `grep -v -e "^#" -e "^$" station.conf > active-settings.txt`. A pattern of `#` without `^` would also remove a setting that has a `#` later in the line.
