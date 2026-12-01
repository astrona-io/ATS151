# The lab's own checks. check.py runs this file with wants(), answer(),
# read(), stat(), student_shell() and the other helpers defined.
TOP = [('14', '203.0.113.10'), ('11', '198.51.100.23'), ('9', '192.0.2.44'), ('7', '203.0.113.77'), ('5', '198.51.100.5')]
WARNINGS = 'WARN  bay 2: door sensor offline\nWARN  bay 5: temperature 31 C'

if wants('top-ips'):
    require_workspace()
    rows = [tuple(line.split()) for line in answer('top-ips.txt').splitlines() if line.strip()]
    assert rows == TOP, \
        'top-ips.txt does not hold the five busiest addresses with their counts, largest first'

if wants('ip-count'):
    require_workspace()
    assert answer('ip-count.txt') == '8', \
        'ip-count.txt does not hold the number of different addresses in access.log'

if wants('warnings'):
    require_workspace()
    assert answer('warnings.txt') == WARNINGS, \
        'warnings.txt does not hold exactly the two WARN lines of check-cargo.sh'
