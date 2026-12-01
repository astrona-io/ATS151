# Starting Environment

The lab VM runs Ubuntu 24.04. The workspace `~/logs-151-010-01-01` holds `flight.log`, a log file with 16 lines, and `beacon.log`, which the service `lab-beacon` adds a line to every 3 seconds. About once a minute, the beacon writes a line with a docking code that is new for every lab.

Read the end of the flight log, follow the beacon log until the code appears, and count the error lines of the flight log.
