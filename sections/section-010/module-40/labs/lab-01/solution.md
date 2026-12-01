# Set Up The Shell For A Station Tool — Solution

You solve this lab with `export` lines in `~/.bashrc`, `source`, and `>`. Keep `astrona submit --watch` running in a second terminal: it grades the lab again and again while you work and records nothing. Each check passes as you finish its task.

## Step 1: look at the starting state

Start `bash`, move into the workspace and try the script:

```sh
bash
cd ~/tools-151-010-04-01
ls bin
beacon
bin/beacon
```

```text
beacon
bash: beacon: command not found
beacon online in unknown region
```

The shell does not find `beacon` by its name, because `bin` is not in `PATH`. Run by its path, the script works but does not know the region.

## Step 2: add the settings to ~/.bashrc (checks `region-variable` and `tools-path`)

Every new `bash` reads `~/.bashrc`, so the settings go there. Make a backup first, then open the file:

```sh
cp ~/.bashrc ~/.bashrc.bak
nano ~/.bashrc
```

Go to the end of the file and add these lines:

```sh
export STATION_REGION=north-ring
export PATH="$PATH:$HOME/tools-151-010-04-01/bin"
```

The `$PATH` at the front keeps every folder that is already there. Save with Ctrl+O and Enter, and leave `nano` with Ctrl+X. Check the end of the file:

```sh
tail -n 2 ~/.bashrc
```

```text
export STATION_REGION=north-ring
export PATH="$PATH:$HOME/tools-151-010-04-01/bin"
```

## Step 3: load the settings and check them

The running shell does not know the new lines yet. Load them with `source`:

```sh
source ~/.bashrc
printenv STATION_REGION
command -v beacon
```

```text
north-ring
/home/student/tools-151-010-04-01/bin/beacon
```

## Step 4: save the output of beacon (check `beacon-output`)

Run the script by its name, and send its output into the answer file:

```sh
beacon > beacon-output.txt
cat beacon-output.txt
```

```text
beacon online in north-ring
```

## Step 5: submit

When `astrona submit --watch` shows every check passing, stop it with Ctrl+C and run `astrona submit`. This grades the lab for real, ends the attempt and removes the lab. To undo the change on your own machine, copy the backup back with `cp ~/.bashrc.bak ~/.bashrc` and start a new shell.

## Common pitfalls

> [!WARNING]
> - Settings typed at the prompt are gone in the next shell, and the checks start a new shell. Put them in `~/.bashrc`.
> - `PATH="$HOME/tools-151-010-04-01/bin"` without `$PATH` removes the standard folders, and commands such as `ls` stop working.
> - `STATION_REGION=north-ring` without `export` is not passed to `beacon`, so it still prints `unknown region`.
> - Run `beacon > beacon-output.txt` after `source ~/.bashrc`, or the file holds `unknown region`.
