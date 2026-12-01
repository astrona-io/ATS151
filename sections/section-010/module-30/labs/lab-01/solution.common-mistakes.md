---
title: Common Mistakes
order: 1
summary: The mistakes that keep a check red in this lab, and how to fix each one.
---

# Common Mistakes

Each mistake below keeps one check red. The fix is one command.

## top-ips.txt lists one address several times

`uniq -c` counts only equal lines that come right after each other. Sort the addresses first: `cut -d " " -f 1 access.log | sort | uniq -c | sort -n -r | head -n 5 > top-ips.txt`.

## top-ips.txt starts with the smallest counts

`sort -n` sorts from small to large. Add `-r` to reverse the order.

## top-ips.txt holds addresses without counts

`sort -u` or `uniq` without `-c` drops the counts. Use `uniq -c`.

## ip-count.txt holds 52

`wc -l access.log` counts every request, not the different addresses. Count the output of `sort -u` instead: `cut -d " " -f 1 access.log | sort -u | wc -l > ip-count.txt`.

## warnings.txt holds the OK lines

`>` saves standard output, and the `OK` lines are on standard output. Run `./check-cargo.sh 2> warnings.txt > /dev/null`.

## warnings.txt is empty after ./check-cargo.sh | grep WARN > warnings.txt

A pipe passes only standard output, so `grep` never sees the `WARN` lines. Use `2>`.
