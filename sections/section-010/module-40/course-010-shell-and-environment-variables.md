# Shell And Environment Variables

A program prints files in the wrong folder, or a script cannot find its settings. Before you read its code, look at what it was told: the variables it got from the shell that started it.

## Read a variable

A variable is a name that holds a value. Variable names are written in capital letters by custom. Put `$` in front of the name and the shell replaces it with the value before the command runs.

Start `bash` and print two variables that every login has. `HOME` is your home folder, and `SHELL` is your login shell:

```sh
bash
echo $HOME
echo $SHELL
```

```text
/home/student
/bin/bash
```

`printenv` prints environment variables, without the `$`. Run alone, it prints all of them, one per line:

```sh
printenv HOME
```

```text
/home/student
```

## Set a shell variable

Write the name, `=` and the value, with no spaces around `=`:

```sh
CREW=6
echo $CREW
```

```text
6
```

This is a shell variable: only the current shell knows it.

## Pass a variable to a child process with export

Every command that the shell starts is a child process, a new program that gets a copy of the environment of the shell. The environment holds only the variables that are marked for export, called environment variables. A shell variable stays behind.

A new `bash` is a child process, so it shows what a child sees. `bash -c` runs one command line and exits; the single quotes stop the current shell from replacing `$CREW` itself:

```sh
bash -c 'echo "child sees: $CREW"'
```

```text
child sees: 
```

The child sees nothing. `export` marks the variable for export:

```sh
export CREW
bash -c 'echo "child sees: $CREW"'
```

```text
child sees: 6
```

Now `printenv` lists it too, because it is part of the environment:

```sh
printenv CREW
```

```text
6
```

You can set and export in one step with `export NAME=value`. A child gets a copy, so a change in the child never reaches the parent shell.

![Diagram: the parent shell holds CREW and a shell variable; after export, a child process started by the shell gets a copy of CREW; an unexported variable stays in the parent only](images/export-to-child.svg)

The drawing shows which variables a child process gets from the shell that starts it.

## Remove a variable with unset

`unset` removes the variable from the shell and the environment:

```sh
unset CREW
printenv CREW
echo $?
```

```text
1
```

`printenv` prints nothing, and its exit status, which `$?` holds, is `1`: there is no such variable.

Every variable you set this way lives only in the current shell. When you close it with `exit`, the variables are gone.

> [!NOTE]
> Fedora and RHEL work the same way, with `bash` as the default login shell. The variables `HOME`, `SHELL`, `PATH` and `USER` exist on both.

You can now read a variable with `echo $NAME` and `printenv NAME`, set one with `NAME=value`, pass it to child processes with `export`, and remove it with `unset`.

## Common pitfalls

> [!WARNING]
> - `CREW = 6` with spaces runs a command named `CREW`. Write `CREW=6`.
> - A variable set without `export` is not seen by scripts and programs you start. Use `export`.
> - `echo CREW` prints the word `CREW`. Use `echo $CREW` to print the value.
> - A script cannot set a variable in the shell that started it, because it runs as a child process.
