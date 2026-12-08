#!/bin/bash
# Practical 2: Basic Commands of Linux OS (Navigation, File Manipulation, Viewing, Lookup)

# 1. Directory Creation & Navigation Setup
pwd
mkdir -p ~/linux_lab/docs
cd ~/linux_lab

# 2. File Creation & Manipulation
echo "Line 1: Linux system administration" > sample.txt
echo "Line 2: Command line interface basics" >> sample.txt
cp -v sample.txt docs/sample_backup.txt
mv -v sample.txt primary.txt

# 3. Viewing File Contents
cat -n primary.txt
less /etc/passwd

# 4. Binary & Documentation Inquiry
whereis ls
whatis cat
whatis less

# 5. Safe Directory Cleanup
cd ~
rm -r -i ~/linux_lab
