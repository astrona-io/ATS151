# Guided Practice: Pipes And Redirection

This is a playground, not a lab. Nothing is graded. Use it to follow the commands on the module pages.

## Starting state

The virtual machine runs Ubuntu 24.04. You are logged in as the user `student`. The folder `/srv/station` holds:

- `station.conf`: a short settings file;
- `access.log`: a short web server log, one request per line.

You can read both files but not change them. Files you create go in your home folder, `~`.

The terminal starts in the small shell `sh`. Start `bash` first and move into the folder:

```sh
bash
cd /srv/station
```

## Things to try

1. Write the first two lines of `station.conf` to `~/copy.txt` with `>`, then add the last line with `>>`.
2. Run `head -n 2 station.conf missing.conf`, then send its errors to `~/errors.txt` with `2>`.
3. Send both streams into one file with `> ~/all.txt 2>&1`, and hide the error with `2> /dev/null`.
4. Count the lines with `wc -l < access.log`.
5. Cut out the addresses with `cut -d " " -f 1 access.log | head -n 4`.
6. Rank the addresses with `cut -d " " -f 1 access.log | sort | uniq -c | sort -n -r | head -n 3`.
7. Count the different addresses with `cut -d " " -f 1 access.log | sort -u | wc -l`.

## Clean up

Remove the files you created with `rm ~/copy.txt ~/errors.txt ~/all.txt`. Leave `bash` with `exit`. The playground is removed when you finish the module.
