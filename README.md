System Monitoring Script

- Project Overview

This project is a Linux shell scripting-based system monitoring tool developed for basic DevOps and system administration tasks.

The script monitors:

* Disk usage
* Memory usage
* CPU-consuming processes

It generates alerts when predefined thresholds are exceeded and logs alert messages into a log file with timestamps.


- Features

* Monitor disk usage percentage
* Monitor memory usage percentage
* Display top CPU-consuming processes
* Generate alert messages for high resource usage
* Log alerts into a file with timestamps
* Simple and lightweight Bash scripting solution


- Technologies Used

* Bash Shell Scripting
* Linux Commands:
  . df
  . free
  . ps
  . awk
* Git & GitHub


- Project Structure

system-monitoring-script/
│
├── system_monitor.sh
├── alert.log
└── README.md


- How to Run the Script

# Step 1: Give Execute Permission

chmod +x system_monitor.sh

# Step 2: Run the Script

./system_monitor.sh

# Sample Output

=======================DISK USAGE=================================

Current Disk Usage Percentage : 30%

======================MEMORY USAGE=================================

Current Memory Percentage : 11%

=========================CPU USAGE==================================

Top running Processes

USER       PID %CPU %MEM    VSZ   RSS TTY      STAT START   TIME COMMAND
admin     1615 100  0.1   10884  4588 pts/0   R+   20:29   0:00 ps aux
admin     1602  10  0.1    7340  3692 pts/0   S+   20:20   0:00 ./system_monitor.sh

[ALERT] High CPU Usage : 100%


- Alert Logging

All alerts are stored inside:

alert.log

Example log entry:

[2026-05-14 20:30:15] [ALERT] High Memory Usage : 82%

- Sample Git Commits

* Initialize project structure
* Add disk monitoring logic
* Add memory monitoring
* Implement CPU process monitoring
* Add logging functionality
* Create README documentation


- Learning Outcomes

Through this project, the following concepts were practiced:

* Linux system monitoring
* Shell scripting
* Process monitoring
* Bash functions
* Log handling
* Command pipelines
* Git and GitHub workflow
