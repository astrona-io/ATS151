# The lab's own checks. check.py runs this file with wants(), answer(),
# read(), stat(), student_shell() and the other helpers defined.
LAST_FIVE = '\n'.join([
    '2026-12-01T09:09:15Z INFO  navigation: correction burn planned',
    '2026-12-01T09:10:40Z ERROR engine: temperature high',
    '2026-12-01T09:11:00Z INFO  engine: thrust 60%',
    '2026-12-01T09:12:30Z INFO  engine: temperature normal',
    '2026-12-01T09:14:00Z INFO  navigation: correction burn done',
])

if wants('last-five'):
    require_workspace()
    assert answer('last-five.txt') == LAST_FIVE, 'last-five.txt does not hold the last 5 lines of flight.log'

if wants('docking-code'):
    require_workspace()
    code = read('/var/lib/lab-beacon/docking-code').strip()
    assert code, 'The lab has no docking code'
    assert answer('docking-code.txt') == code, 'docking-code.txt does not hold the docking code from beacon.log'

if wants('error-count'):
    require_workspace()
    assert answer('error-count.txt') == '4', 'error-count.txt does not hold the number of ERROR lines in flight.log'
