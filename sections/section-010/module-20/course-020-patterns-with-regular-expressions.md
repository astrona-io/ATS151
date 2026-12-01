# Patterns With Regular Expressions

A plain word often matches too much. A search for `log_level` in a settings file also finds the line where the setting is switched off with a comment. To match exactly the lines you mean, `grep` understands regular expressions: patterns in which a few characters have a special meaning, such as "the start of the line" or "any digit".

## Anchor a pattern with ^ and $

Start `bash` and move into the folder of your playground:

```sh
bash
cd /srv/station
```

`station.conf` is a settings file. Lines that start with `#` are comments, which programs ignore:

```sh
cat station.conf
```

```text
# Station settings
# Lines that start with # are comments.

name=starport
region=north-ring

# Logging
log_level=info
#log_level=debug
max_crew=6
```

A plain search for `log_level` finds the setting and the comment:

```sh
grep log_level station.conf
```

```text
log_level=info
#log_level=debug
```

The sign `^` means "the start of the line". `^log_level` matches only lines that begin with `log_level`, so the comment is left out:

```sh
grep "^log_level" station.conf
```

```text
log_level=info
```

The sign `$` means "the end of the line". `"=6$"` matches lines that end with `=6`, and `"^$"` matches an empty line: the start followed at once by the end. Put patterns with special signs in double quotes, so that the shell passes them to `grep` unchanged.

## Remove comments and empty lines

Together with `-v`, the anchors show only the settings that are in use. The option `-e` gives `grep` one pattern, and you can give it more than once; a line matches when it matches any of them. This command hides comment lines and empty lines:

```sh
grep -v -e "^#" -e "^$" station.conf
```

```text
name=starport
region=north-ring
log_level=info
max_crew=6
```

Four settings are in use. This is a quick way to read a long configuration file that is mostly comments.

## Match any character or a set of characters

A dot `.` matches any one character. `.*` matches any number of any characters, including none. This pattern finds lines with `for`, then anything, then `from 203`:

```sh
grep "for .* from 203" auth.log
```

```text
Nov 30 08:07:30 starport sshd[1230]: Failed password for invalid user admin from 203.0.113.30 port 41022 ssh2
```

Square brackets match one character from a set. `[0-9]` matches any one digit, and `[abc]` matches `a`, `b` or `c`:

```sh
grep "port 5041[0-9]" auth.log
```

```text
Nov 30 08:03:40 starport sshd[1210]: Failed password for kai from 198.51.100.20 port 50410 ssh2
Nov 30 08:03:44 starport sshd[1210]: Failed password for kai from 198.51.100.20 port 50410 ssh2
```

Because `.` matches any character, the pattern `192.0.2.10` also matches `192x0y2z10`. To match a real dot, write `\.`, as in `"192\.0\.2\.10"`.

## Match one of several words with -E

The option `-E` turns on extended regular expressions, in which `|` means "or". This finds every line with `Accepted` or `Failed`:

```sh
grep -E "Accepted|Failed" auth.log
```

```text
Nov 30 08:01:02 starport sshd[1201]: Accepted publickey for nova from 192.0.2.10 port 50122 ssh2
Nov 30 08:03:40 starport sshd[1210]: Failed password for kai from 198.51.100.20 port 50410 ssh2
Nov 30 08:03:44 starport sshd[1210]: Failed password for kai from 198.51.100.20 port 50410 ssh2
Nov 30 08:07:30 starport sshd[1230]: Failed password for invalid user admin from 203.0.113.30 port 41022 ssh2
Nov 30 08:11:15 starport sshd[1251]: Accepted password for kai from 198.51.100.20 port 50433 ssh2
```

The quotes matter here too: without them, the shell reads `|` as a pipe between two commands.

## Match whole words with -w

A pattern matches anywhere in a line, also inside a longer word. `grep crew station.conf` prints `max_crew=6`, because `crew` is part of `max_crew`. The option `-w` (word) matches the pattern only as a whole word, with no letter, digit or `_` right before or after it. `grep -w crew station.conf` prints nothing, because the `_` joins `crew` to `max`.

![Diagram: how grep reads the pattern ^log_level, "=6$", port 5041[0-9] and Accepted|Failed, and which lines each one matches](images/grep-patterns.svg)

The drawing sums up the special signs of this page and an example match for each.

Every command on this page only reads files, so there is nothing to undo.

> [!TIP]
> **Why this matters for cloud native:** you search container output the same way. `kubectl logs <pod> | grep -i error` keeps only the error lines of a Pod, and `kubectl get pods -A | grep -v Running` shows only the Pods that are not running.

You can now anchor a pattern with `^` and `$`, match any character with `.` and a set with `[0-9]`, give several patterns with `-e` or `-E`, and match whole words with `-w`.

## Common pitfalls

> [!WARNING]
> - Without quotes, the shell changes some special signs before `grep` sees them: `|` becomes a pipe and `*` can turn into file names. Quote every pattern that has special signs.
> - `.` matches any character, not only a dot. Write `\.` for a real dot.
> - `grep "Accepted|Failed"` without `-E` searches for the text `Accepted|Failed` with a real `|` sign and finds nothing.
> - `grep -v "^#"` alone keeps the empty lines. Add `-e "^$"` to hide them too.
