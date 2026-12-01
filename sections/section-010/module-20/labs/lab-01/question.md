# Find Failed Logins And Active Settings With grep

The workspace `~/search-151-010-02-01` holds `auth.log`, a login log; `configs`, a folder of settings files with a folder inside it; and `station.conf`, a settings file with comments and empty lines.

1. Save every line of `auth.log` that contains `Failed password`, and no other line, to `failed-logins.txt`.
2. Save the names of the files under `configs`, in any folder depth, that contain `debug=true` to `config-files.txt`, one per line.
3. Save the lines of `station.conf` that are neither comments (starting with `#`) nor empty to `active-settings.txt`.

All three files go in `~/search-151-010-02-01`. You are done when `astrona submit --watch` shows every check passing. Do not change `auth.log`, `station.conf` or the files in `configs`.
