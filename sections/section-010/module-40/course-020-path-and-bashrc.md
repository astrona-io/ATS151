# PATH And ~/.bashrc

You copied a small tool into a folder of your own, and the shell says `command not found`. The tool is there and you may run it, but the shell does not look in that folder. The variable `PATH` decides where the shell looks.

## Read PATH

Start `bash` and print `PATH`:

```sh
bash
echo $PATH
```

```text
/usr/local/sbin:/usr/local/bin:/usr/sbin:/usr/bin:/sbin:/bin
```

`PATH` is a list of folders separated by `:`. When you type a command name without a `/` in it, the shell searches these folders from left to right and runs the first file with that name that it may run.

## Find where a command lives

`type` tells you what the shell will run for a name: an alias, a built-in command of the shell, or a file. `which` prints the file it finds in `PATH`:

```sh
type ls
which ls
```

```text
ls is aliased to `ls --color=auto'
/usr/bin/ls
```

`ls` is an alias, a short name that the shell replaces with `ls --color=auto`, and that command is the file `/usr/bin/ls`. `command -v NAME` prints what the shell runs for a name and prints nothing when it finds nothing, which makes it handy in scripts.

## Run a command that is not in PATH

Your home folder holds the script `station-tools/status`. Run it by its name:

```sh
status
```

```text
bash: status: command not found
```

`~/station-tools` is not in `PATH`. A name with a `/` in it is a path, and the shell runs that file without searching:

```sh
~/station-tools/status
```

```text
status: all systems normal (region: not set)
```

The script reads the variable `STATION_REGION`. Export it, and the script, a child process, sees it:

```sh
export STATION_REGION=north-ring
~/station-tools/status
```

```text
status: all systems normal (region: north-ring)
```

## Add a folder to PATH

Set `PATH` to its old value, a `:` and the new folder. Keeping `$PATH` at the front keeps every folder that was already there:

```sh
PATH="$PATH:$HOME/station-tools"
echo $PATH
```

```text
/usr/local/sbin:/usr/local/bin:/usr/sbin:/usr/bin:/sbin:/bin:/home/student/station-tools
```

`PATH` is already an environment variable, so there is no need to export it again. Now the name works:

```sh
status
command -v status
```

```text
status: all systems normal (region: north-ring)
/home/student/station-tools/status
```

This change lives only in the current shell. Leave `bash` with `exit`, and `STATION_REGION` and the new `PATH` are gone.

## Make the change last with ~/.bashrc

Every new interactive `bash` reads the file `~/.bashrc` in your home folder when it starts. Settings that you add to it apply to every new shell. Make a backup first, so you can undo the change:

```sh
bash
cp ~/.bashrc ~/.bashrc.bak
nano ~/.bashrc
```

Go to the end of the file and add these lines:

```sh
export STATION_REGION=north-ring
export PATH="$PATH:$HOME/station-tools"
```

Save with Ctrl+O and Enter, and leave `nano` with Ctrl+X. Check the end of the file:

```sh
tail -n 2 ~/.bashrc
```

```text
export STATION_REGION=north-ring
export PATH="$PATH:$HOME/station-tools"
```

The running shell read `~/.bashrc` before you changed it, so it does not know the new lines yet. `source` runs the file in the current shell:

```sh
source ~/.bashrc
command -v status
status
```

```text
/home/student/station-tools/status
status: all systems normal (region: north-ring)
```

Every new shell now gets both settings. To check, leave this shell with `exit`, which also drops what `source` loaded, and start a new `bash`. It knows nothing from the old shell, so the settings can only come from `~/.bashrc`:

```sh
exit
bash
printenv STATION_REGION
command -v status
```

```text
north-ring
/home/student/station-tools/status
```

## Undo the change

Copy the backup back over `~/.bashrc`. Then leave the shell and start a new one, which reads the old file:

```sh
cp ~/.bashrc.bak ~/.bashrc
exit
bash
printenv STATION_REGION
command -v status
echo $?
```

```text
1
```

Neither command prints a value, and `command -v` ends with exit status `1`. Remove the backup:

```sh
rm ~/.bashrc.bak
```

> [!NOTE]
> On Fedora and RHEL, `~/.bashrc` works the same way. A login shell, such as an SSH login, reads `~/.bash_profile` first; on these systems, and on Ubuntu with `~/.profile`, that file reads `~/.bashrc` in turn.

> [!TIP]
> **Why this matters for cloud native:** tools such as `kubectl` and `helm` are often installed into a folder of your own, such as `~/.local/bin`, that must be in `PATH`. They also read environment variables, such as `KUBECONFIG`, which names the file that holds cluster access; an `export KUBECONFIG=...` line in `~/.bashrc` sets it for every new shell. Container images and Pods set environment variables the same way for the programs inside them.

You can now read `PATH`, find a command with `type`, `which` and `command -v`, add a folder to `PATH`, keep settings in `~/.bashrc`, load them with `source`, and undo the change from a backup.

## Common pitfalls

> [!WARNING]
> - `PATH="$HOME/station-tools"` without `$PATH` removes every other folder, and commands such as `ls` stop working in that shell. Always keep `$PATH` in the new value.
> - A new line in `~/.bashrc` does nothing in the running shell. Run `source ~/.bashrc` or start a new shell.
> - A `>` instead of `>>` when you add a line to `~/.bashrc` from the command line replaces the whole file. Use `nano`, and keep a backup.
> - `which` does not know aliases and built-in commands. Use `type` to see what the shell really runs.
