# Rank Web Requests And Split Error Output

The workspace `~/pipes-151-010-03-01` holds `access.log`, a web server log with one request per line and the client address in the first field, and `check-cargo.sh`, a script that prints `OK` lines and `WARN` lines.

1. Save the five addresses that sent the most requests to `top-ips.txt`, one per line, each with its number of requests in front, largest first. This is the output format of `uniq -c`.
2. Save the number of different addresses in `access.log` to `ip-count.txt`. The file holds only the number.
3. Run `check-cargo.sh` and save its error output, the `WARN` lines, to `warnings.txt`. The file holds no `OK` line.

All three files go in `~/pipes-151-010-03-01`. You are done when `astrona submit --watch` shows every check passing. Do not change `access.log` or `check-cargo.sh`.
