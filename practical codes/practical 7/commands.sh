#!/bin/bash
# Practical 7: Git Installation, Configuration, Staging, Committing, and History

# 1. Install Git (Ubuntu/Debian)
sudo apt update
sudo apt install git -y
git --version

# 2. Configure Git Identity
git config --global user.name "Gavesh"
git config --global user.email "gavesh26cse@gmail.com"
git config --global init.defaultBranch main
git config --list

# 3. Initialize Repository & Create Sample Files
mkdir -p ~/git_demo
cd ~/git_demo
git init
echo "# Git Fundamentals Demo" > README.md
echo "console.log('Hello Git');" > app.js
git status

# 4. Stage and Commit
git add README.md
git add .
git status
git commit -m "Initial commit: Add README.md and app.js"
git status

# 5. Modify, Inspect Diff, and Second Commit
echo "This lab covers basic Git operations." >> README.md
git diff
git add README.md
git commit -m "docs: Update README with lab summary"

# 6. View Commit History
git log
git log --oneline
git log --stat
