#!/bin/bash
# Practical 13: Linux System Performance Monitoring (top, htop, vmstat, iostat, free)

# 1. Monitor CPU and Running Processes with top (press 'q' to quit)
top

# 2. Install & Run htop (press 'F10' to quit)
sudo apt update
sudo apt install htop
htop

# 3. Monitor Virtual Memory & CPU Activity (press Ctrl+C to stop continuous mode)
vmstat
vmstat 2

# 4. Monitor Disk Activity with iostat (install sysstat if missing)
sudo apt install sysstat
iostat
iostat 2

# 5. Monitor Memory and Swap Usage
free -h
