# Redirect Output And Errors

You ran a command and its output is exactly what you need for a report. You could copy it from the screen by hand, but the shell can write it into a file for you. The shell can also keep error messages apart from the real output, so that one does not spoil the other.

## The three standard streams

Every command that the shell starts gets three standard streams, which are numbered channels for text. Standard input (stream 0) is where the command reads text from; by default, that is the keyboard. Standard output (stream 1) is where it writes its result. Standard error (stream 2) is where it writes error messages. By default, both output and error go to the terminal, so they look the same on the screen.

![Diagram: a command reads standard input 0 from the keyboard or a file with <, writes standard output 1 to the screen or a file with > or >>, and writes standard error 2 to the screen or a file with 2>](images/standard-streams.svg)

The drawing shows the three streams of a command and the sign that sends each one to a file.

## Write output to a file with > and >>

Start `bash` and move into the folder of your playground:

```sh
bash
cd /srv/station
```

The sign `>` sends standard output into a file instead of the screen. The shell creates the file, or empties it first if it exists. You cannot write in `/srv/station`, so write into your home folder, `~`:

```sh
head -n 2 station.conf > ~/copy.txt
```

The command prints nothing: its output went into the file. `cat` shows what is in it:

```sh
cat ~/copy.txt
```

```text
# Station settings
# Lines that start with # are comments.
```

The sign `>>` adds the output to the end of a file and keeps what is already there:

```sh
tail -n 1 station.conf >> ~/copy.txt
cat ~/copy.txt
```

```text
# Station settings
# Lines that start with # are comments.
max_crew=6
```

## Send error messages with 2>

Ask `head` for two files, one of which does not exist. It prints the good file on standard output and an error message on standard error:

```sh
head -n 2 station.conf missing.conf
```

```text
==> station.conf <==
# Station settings
# Lines that start with # are comments.
head: cannot open 'missing.conf' for reading: No such file or directory
```

Now send only standard output into a file. The error still appears on the screen, because `>` moves only stream 1:

```sh
head -n 2 station.conf missing.conf > ~/out.txt
```

```text
head: cannot open 'missing.conf' for reading: No such file or directory
```

`2>` sends stream 2, the errors, into a file instead. The good output stays on the screen, and `~/errors.txt` holds the error message:

```sh
head -n 2 station.conf missing.conf 2> ~/errors.txt
```

```text
==> station.conf <==
# Station settings
# Lines that start with # are comments.
```

To send both streams into one file, write `> file 2>&1`. `2>&1` means "send stream 2 to the same place as stream 1", so the order matters: first `>`, then `2>&1`:

```sh
head -n 2 station.conf missing.conf > ~/all.txt 2>&1
cat ~/all.txt
```

```text
==> station.conf <==
# Station settings
# Lines that start with # are comments.
head: cannot open 'missing.conf' for reading: No such file or directory
```

The `head` command printed nothing on the screen, and `~/all.txt` holds the output and the error.

## Throw output away with /dev/null

`/dev/null` is a special file that throws away everything written to it. Send a stream there when you do not need it. This command shows the output and hides the error:

```sh
head -n 2 station.conf missing.conf 2> /dev/null
```

```text
==> station.conf <==
# Station settings
# Lines that start with # are comments.
```

## Read input from a file with <

The sign `<` connects a file to standard input. Many commands can open a file themselves, so you see `<` less often. The difference shows in `wc`: when it reads from standard input, it does not know a file name and prints only the number:

```sh
wc -l < access.log
```

```text
16
```

## Clean up

Remove the files you created in your home folder:

```sh
rm ~/copy.txt ~/out.txt ~/errors.txt ~/all.txt
```

> [!NOTE]
> Redirection is part of the shell, not of the commands, so it works the same on Fedora and RHEL and in every POSIX shell, `sh` included.

You can now send output to a file with `>` and `>>`, send errors with `2>`, join both with `2>&1`, throw a stream away with `/dev/null`, and feed a file to standard input with `<`.

## Common pitfalls

> [!WARNING]
> - `>` empties the file before the command runs. `sort notes.txt > notes.txt` leaves `notes.txt` empty. Write to a new file instead.
> - Use `>>` to add to a file. One `>` too few replaces everything in it.
> - `2>&1 > file` sends the errors to the screen, not the file. Write `> file 2>&1`.
> - There is no space in `2>`. `2 > file` passes `2` to the command as an argument and redirects standard output.
