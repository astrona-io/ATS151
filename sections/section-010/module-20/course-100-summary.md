# Summary

`grep` prints the lines of a file that match a pattern, and leaves the file unchanged. It is the fastest way to find one event in a long log or one setting in a large configuration. When nothing matches, it prints nothing.

Its options change the search. `-i` ignores the difference between capital and small letters, `-n` puts the line number in front of each match, `-v` prints the lines that do not match, and `-c` prints only the number of matching lines. `-r` searches every file in a folder and the folders inside it, and `-l` prints only the names of the files that match.

Regular expressions make a pattern exact. `^` matches the start of a line and `$` its end, so `"^#"` finds comment lines and `"^$"` finds empty lines. `.` matches any one character, `.*` any run of characters, and `[0-9]` one digit. `-E` turns on extended patterns, in which `|` means "or", `-e` gives more than one pattern, and `-w` matches whole words only. Quote every pattern that has spaces or special signs.

- `grep <pattern> <file>`: the matching lines.
- `-i`, `-n`, `-v`, `-c`: ignore case, number, invert, count.
- `-r <folder>`, `-r -l <folder>`: search a folder, list matching files.
- `^`, `$`, `.`, `[0-9]`, `-E "a|b"`, `-w`: exact patterns.
- `grep -v -e "^#" -e "^$" <file>`: the settings in use.

<!-- astrona:playground:destroy -->
