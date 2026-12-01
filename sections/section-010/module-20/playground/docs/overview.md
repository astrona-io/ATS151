# Guided Practice: Search Text With grep

This is a playground, not a lab. Nothing is graded. Use it to follow the commands on the module pages.

## Starting state

The virtual machine runs Ubuntu 24.04. You are logged in as the user `student`. The folder `/srv/station` holds:

- `auth.log`: a short login log with good and failed logins;
- `station.conf`: a settings file with comments and empty lines;
- `configs`: a folder of small settings files, some of them in a folder of their own.

The terminal starts in the small shell `sh`. Start `bash` first and move into the folder:

```sh
bash
cd /srv/station
```

## Things to try

1. Find the failed logins with `grep Failed auth.log`, then count them with `grep -c "Failed password" auth.log`.
2. Compare `grep failed auth.log` with `grep -i failed auth.log`.
3. Number the lines with `grep -n kai auth.log`, and hide the SSH lines with `grep -v sshd auth.log`.
4. Search the folder with `grep -r debug=true configs`, then list only the files with `grep -r -l debug=true configs`.
5. Compare `grep log_level station.conf` with `grep "^log_level" station.conf`.
6. Show only the settings in use with `grep -v -e "^#" -e "^$" station.conf`.
7. Try `grep -E "Accepted|Failed" auth.log` and `grep "port 5041[0-9]" auth.log`.

## Clean up

These commands only read files, so there is nothing to undo. Leave `bash` with `exit`. The playground is removed when you finish the module.
