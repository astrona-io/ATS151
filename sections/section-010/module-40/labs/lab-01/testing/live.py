# The lab's own checks. check.py runs this file with wants(), answer(),
# read(), stat(), student_shell() and the other helpers defined.
if wants('region-variable'):
    require_workspace()
    region = student_shell('printenv STATION_REGION', interactive=True).stdout.strip()
    assert region == 'north-ring', \
        'A new bash shell does not have the environment variable STATION_REGION=north-ring'

if wants('tools-path'):
    require_workspace()
    found = student_shell('readlink -f "$(command -v beacon)"', interactive=True).stdout.strip()
    assert found == WORKSPACE + '/bin/beacon', \
        'A new bash shell does not find beacon through PATH'
    sort = student_shell('command -v sort', interactive=True).stdout.strip()
    assert sort == '/usr/bin/sort', \
        'PATH in a new bash shell lost the standard folders'

if wants('beacon-output'):
    require_workspace()
    assert answer('beacon-output.txt') == 'beacon online in north-ring', \
        'beacon-output.txt does not hold the output of beacon run with STATION_REGION=north-ring'
