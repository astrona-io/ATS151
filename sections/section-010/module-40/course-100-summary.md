# Summary

A variable is a name that holds a value, and `$NAME` puts the value into a command line. `NAME=value`, with no spaces, sets a shell variable that only the current shell knows. `export` turns it into an environment variable, and every child process that the shell starts gets a copy of the environment. `printenv NAME` prints an environment variable, and `unset NAME` removes a variable.

`PATH` is the list of folders, separated by `:`, that the shell searches from left to right for a command name without a `/`. `type` shows what the shell runs for a name, `which` and `command -v` print the file it finds, and a name with a `/` runs that file without any search. `PATH="$PATH:$HOME/tools"` adds a folder and keeps the old ones.

Variables set at the prompt are gone when the shell exits. Every new interactive `bash` reads `~/.bashrc`, so `export` lines added there apply to every new shell. `source ~/.bashrc` loads the file into the running shell. A backup copy made before the edit is the simplest way to undo it.

- `echo $NAME`, `printenv NAME`: read a variable.
- `export NAME=value`, `unset NAME`: set and export a variable, remove it.
- `type`, `command -v`, `which`: find what the shell runs for a name.
- `export PATH="$PATH:$HOME/tools"` in `~/.bashrc`, then `source ~/.bashrc`: add a folder to `PATH` for every new shell.

<!-- astrona:playground:destroy -->
