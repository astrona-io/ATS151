# Guided Practice: Environment Variables And PATH

This is a playground, not a lab. Nothing is graded. Use it to follow the commands on the module pages.

## Starting state

The virtual machine runs Ubuntu 24.04. You are logged in as the user `student`. Your home folder holds the folder `station-tools` with one script, `status`. The script prints the status of the station and reads the variable `STATION_REGION`. The folder is not in `PATH`.

The terminal starts in the small shell `sh`. Start `bash` first:

```sh
bash
```

## Things to try

1. Print `HOME`, `SHELL` and `PATH` with `echo`, then with `printenv`.
2. Set `CREW=6`, check what a child sees with `bash -c 'echo "child sees: $CREW"'`, then run `export CREW` and check again.
3. Remove the variable with `unset CREW`.
4. Compare `type ls`, `which ls` and `command -v ls`.
5. Run `status`, then `~/station-tools/status`.
6. Add the folder with `PATH="$PATH:$HOME/station-tools"` and run `status` again.
7. Back up `~/.bashrc`, add the two `export` lines in `nano`, run `source ~/.bashrc`, and check a new shell.

## Clean up

Copy the backup back with `cp ~/.bashrc.bak ~/.bashrc`, remove it with `rm ~/.bashrc.bak`, and leave `bash` with `exit`. The playground is removed when you finish the module.
