# The lab's own checks. check.py runs this file with wants(), answer(),
# read(), stat(), student_shell() and the other helpers defined.
import posixpath

FAILED = 'Dec  1 08:02:31 starport sshd[2110]: Failed password for kai from 198.51.100.23 port 52211 ssh2\nDec  1 08:02:36 starport sshd[2110]: Failed password for kai from 198.51.100.23 port 52211 ssh2\nDec  1 08:06:45 starport sshd[2125]: Failed password for invalid user test from 203.0.113.77 port 40110 ssh2\nDec  1 08:06:49 starport sshd[2125]: Failed password for invalid user test from 203.0.113.77 port 40110 ssh2\nDec  1 08:15:02 starport sshd[2150]: Failed password for root from 203.0.113.200 port 39001 ssh2'
ACTIVE = '\n'.join(['bay=7', 'mode=automatic', 'door_timeout=30', 'pressure_check=on'])

if wants('failed-logins'):
    require_workspace()
    assert answer('failed-logins.txt') == FAILED, \
        'failed-logins.txt does not hold exactly the "Failed password" lines of auth.log'

if wants('config-files'):
    require_workspace()
    names = [posixpath.basename(line.strip()) for line in answer('config-files.txt').splitlines() if line.strip()]
    assert sorted(names) == ['radio.conf', 'star-tracker.conf'], \
        'config-files.txt does not list exactly the files under configs that contain debug=true'

if wants('active-settings'):
    require_workspace()
    assert answer('active-settings.txt') == ACTIVE, \
        'active-settings.txt does not hold only the lines of station.conf that are not comments or empty'
