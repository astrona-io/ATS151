# Search Files With grep

Someone tried to log in to your server with a wrong password, and you want to see every attempt. The login log has many other lines too: good logins, `sudo` commands, scheduled jobs. `grep` keeps only the lines you ask for, so you see the answer at once.

## Search a file for a word

Start `bash` and move into the folder of your playground:

```sh
bash
cd /srv/station
```

First look at the whole file. `auth.log` is a short copy of a login log, the kind of file that Ubuntu keeps in `/var/log/auth.log`:

```sh
cat auth.log
```

```text
Nov 30 08:01:02 starport sshd[1201]: Accepted publickey for nova from 192.0.2.10 port 50122 ssh2
Nov 30 08:03:40 starport sshd[1210]: Failed password for kai from 198.51.100.20 port 50410 ssh2
Nov 30 08:03:44 starport sshd[1210]: Failed password for kai from 198.51.100.20 port 50410 ssh2
Nov 30 08:05:12 starport sudo:     nova : TTY=pts/0 ; PWD=/home/nova ; USER=root ; COMMAND=/usr/bin/apt update
Nov 30 08:07:30 starport sshd[1230]: Failed password for invalid user admin from 203.0.113.30 port 41022 ssh2
Nov 30 08:09:01 starport CRON[1240]: pam_unix(cron:session): session opened for user root(uid=0)
Nov 30 08:11:15 starport sshd[1251]: Accepted password for kai from 198.51.100.20 port 50433 ssh2
```

`sshd` is the SSH server (the program that accepts remote logins), and it writes one line for every login attempt. `grep` takes a pattern (the text to look for) and a file, and prints every line that contains the pattern:

```sh
grep Failed auth.log
```

```text
Nov 30 08:03:40 starport sshd[1210]: Failed password for kai from 198.51.100.20 port 50410 ssh2
Nov 30 08:03:44 starport sshd[1210]: Failed password for kai from 198.51.100.20 port 50410 ssh2
Nov 30 08:07:30 starport sshd[1230]: Failed password for invalid user admin from 203.0.113.30 port 41022 ssh2
```

Three login attempts failed. `grep` only reads the file and never changes it.

## Change the search with options

The options of `grep` change what it matches and what it prints. Each one below is a single letter, and you can combine them.

### Ignore case with -i

`grep` is case-sensitive. A search for `failed` in small letters finds nothing in this file, and `grep` prints nothing. The option `-i` (ignore case) matches capital and small letters alike:

```sh
grep -i failed auth.log
```

The output is the same three `Failed password` lines as above.

### Number the lines with -n

The option `-n` puts the line number in front of each match. It tells you where to look when you open the file in `less` or an editor:

```sh
grep -n kai auth.log
```

```text
2:Nov 30 08:03:40 starport sshd[1210]: Failed password for kai from 198.51.100.20 port 50410 ssh2
3:Nov 30 08:03:44 starport sshd[1210]: Failed password for kai from 198.51.100.20 port 50410 ssh2
7:Nov 30 08:11:15 starport sshd[1251]: Accepted password for kai from 198.51.100.20 port 50433 ssh2
```

### Invert the match with -v

The option `-v` (invert) prints the lines that do not match. Use it to hide the lines you already understand:

```sh
grep -v sshd auth.log
```

```text
Nov 30 08:05:12 starport sudo:     nova : TTY=pts/0 ; PWD=/home/nova ; USER=root ; COMMAND=/usr/bin/apt update
Nov 30 08:09:01 starport CRON[1240]: pam_unix(cron:session): session opened for user root(uid=0)
```

### Count the matches with -c

The option `-c` (count) prints only the number of matching lines. A pattern with a space must be in quotes, so that the shell passes it to `grep` as one argument:

```sh
grep -c "Failed password" auth.log
```

```text
3
```

## Search a whole folder

Settings often live in many small files under one folder. The option `-r` (recursive) searches every file in a folder and in all the folders inside it. `grep` then puts the file name in front of each match:

```sh
grep -r debug=true configs
```

```text
configs/life-support/oxygen.conf:debug=true
configs/comms.conf:debug=true
```

When you only need to know which files match, add `-l` (list). It prints each matching file name once, without the lines:

```sh
grep -r -l debug=true configs
```

```text
configs/life-support/oxygen.conf
configs/comms.conf
```

The order of the files can differ on your machine, because `grep -r` reads them in the order the file system lists them. `-r -l` can also be written as `-rl`.

Every command on this page only reads files, so there is nothing to undo.

> [!NOTE]
> `grep` and its options are the same on Fedora and RHEL. There, the login log is `/var/log/secure` instead of `/var/log/auth.log`, and `journalctl -u sshd` shows the same events from the systemd journal.

You can now search a file for a word, change the search with `-i`, `-n`, `-v` and `-c`, and search a whole folder with `-r` and `-l`.

## Common pitfalls

> [!WARNING]
> - `grep Failed password auth.log` searches for `Failed` in two files, `password` and `auth.log`, and prints `grep: password: No such file or directory`. Put a pattern with spaces in quotes.
> - `grep` without `-i` treats `Failed` and `failed` as different words.
> - `grep` without `-r` on a folder prints `grep: configs: Is a directory`. Add `-r` to search inside it.
> - When `grep` finds nothing, it prints nothing. An empty output is an answer, not an error.
