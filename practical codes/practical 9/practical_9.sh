#!/bin/bash
# Practical 9: GitHub Repository Setup and Local/Remote Synchronization

# 1. Initialize Local Repository & Commit
mkdir -p ~/github-sync-demo
cd ~/github-sync-demo
git init
echo "# GitHub Synchronization Lab" > README.md
echo "console.log('Sync complete!');" > index.js
git add .
git commit -m "feat: Initial project setup"
git branch -M main

# 2. Connect Remote Repository & Push
git remote add origin https://github.com/gavesh26cse/github-sync-demo.git
git remote -v
git push -u origin main

# 3. Clone into a Secondary Local Copy & Push Update
cd ~
git clone https://github.com/gavesh26cse/github-sync-demo.git cloned_project
cd ~/cloned_project
git log --oneline
echo "New line added from secondary environment." >> README.md
git add README.md
git commit -m "docs: Update README from secondary workspace"
git push

# 4. Pull Updates Back into Original Repository
cd ~/github-sync-demo
git pull origin main
cat README.md
git log --oneline
