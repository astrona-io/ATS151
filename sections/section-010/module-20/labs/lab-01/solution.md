# Find Failed Logins And Active Settings With grep — Solution

You solve this lab with `grep`, its options `-r`, `-l`, `-v` and `-e`, and the anchors `^` and `$`. Keep `astrona submit --watch` running in a second terminal: it grades the lab again and again while you work and records nothing. Each check passes as you finish its task.

## Step 1: look at the starting state

Start `bash`, move into the workspace and list everything in it, folders included:

```sh
bash
cd ~/search-151-010-02-01
ls -R
```

```text
.:
auth.log  configs  station.conf

./configs:
airlock.conf  engine.conf  radio.conf  sensors

./configs/sensors:
star-tracker.conf
```

`ls -R` lists the folder and every folder inside it. One settings file, `star-tracker.conf`, sits in `configs/sensors`.

## Step 2: save the failed logins (check `failed-logins`)

Search for the exact text, with a capital `F` and in quotes because it has a space:

```sh
grep "Failed password" auth.log
```

```text
Dec  1 08:02:31 starport sshd[2110]: Failed password for kai from 198.51.100.23 port 52211 ssh2
Dec  1 08:02:36 starport sshd[2110]: Failed password for kai from 198.51.100.23 port 52211 ssh2
Dec  1 08:06:45 starport sshd[2125]: Failed password for invalid user test from 203.0.113.77 port 40110 ssh2
Dec  1 08:06:49 starport sshd[2125]: Failed password for invalid user test from 203.0.113.77 port 40110 ssh2
Dec  1 08:15:02 starport sshd[2150]: Failed password for root from 203.0.113.200 port 39001 ssh2
```

Five lines match. Send the same output into the answer file:

```sh
grep "Failed password" auth.log > failed-logins.txt
```

## Step 3: list the files with debug=true (check `config-files`)

`-r` searches the folder and the folders inside it, and `-l` prints only the names of the files that match:

```sh
grep -r -l debug=true configs
```

```text
configs/sensors/star-tracker.conf
configs/radio.conf
```

The order can differ on your VM. Save the list:

```sh
grep -r -l debug=true configs > config-files.txt
```

## Step 4: save the active settings (check `active-settings`)

`-v` keeps the lines that do not match, and each `-e` adds a pattern: `"^#"` for comment lines and `"^$"` for empty lines:

```sh
grep -v -e "^#" -e "^$" station.conf
```

```text
bay=7
mode=automatic
door_timeout=30
pressure_check=on
```

The commented-out line `#door_timeout=60` is gone, and so are the empty lines. Save the result:

```sh
grep -v -e "^#" -e "^$" station.conf > active-settings.txt
```

## Step 5: submit

When `astrona submit --watch` shows every check passing, stop it with Ctrl+C and run `astrona submit`. This grades the lab for real, ends the attempt and removes the lab. To clean up on your own machine, remove the answer files with `rm`.

## Common pitfalls

> [!WARNING]
> - `grep -i "failed password"` also matches the line `failed password check skipped for nova`, which is not a failed login. Keep the capital `F` and leave out `-i`.
> - `grep -l debug=true configs/*.conf` misses `configs/sensors/star-tracker.conf`. Use `-r` to search the folders inside `configs` too.
> - `grep -v "^#"` alone keeps the empty lines. Add `-e "^$"`.
> - Without quotes, `grep Failed password auth.log` treats `password` as a file name.
