#!/bin/bash
# Practical 4: Basic User, System Telemetry, Help & Terminal Control Commands

# 1. User Identity & Session Management
whoami
id
id -un
who
tty

# 2. Privilege Escalation References
su --help
sudo -l
# su - developer

# 3. System Telemetry & Environment Commands
uname -a
uptime -p
free -h
hostname
hostname -i
date
cal

# 4. Help, History & Terminal Control
man -f ls
help cd
history
clear
# sudo reboot
