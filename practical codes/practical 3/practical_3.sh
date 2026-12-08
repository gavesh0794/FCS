#!/bin/bash
# Practical 3: Directory-Oriented Commands (cd, pwd, mkdir, rmdir)

# 1. Print Working Directory & Construct Nested Directories
pwd
mkdir -pm 755 app/build/logs/2026
ls -ld app app/build/logs/2026

# 2. Logical vs Physical Path Resolution with Symlink
ln -s /var/www/html link_dir
cd link_dir
pwd -L
pwd -P
cd -

# 3. Nested Directory Creation & Safe Removal
mkdir -pv grandparent/parent/nested
rmdir -pv grandparent/parent/nested
rm link_dir
rmdir -p app/build/logs/2026
