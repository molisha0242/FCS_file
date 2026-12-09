#!/bin/bash
# Practical 9: GitHub repository - create, push, clone and synchronize
# (Create an EMPTY repository named github-sync-demo on GitHub first.)
# Replace YOUR_USERNAME with your GitHub username.

# Create and link local repository
mkdir ~/github-sync-demo
cd ~/github-sync-demo
git init
echo "# GitHub Synchronization Lab" > README.md
echo "console.log('Sync complete!');" > index.js
git add .
git commit -m "feat: Initial project setup"
git branch -M main
git remote add origin https://github.com/YOUR_USERNAME/github-sync-demo.git
git remote -v

# Push local commits to GitHub (use Personal Access Token as password)
git push -u origin main

# Clone the remote repository
cd ~
git clone https://github.com/YOUR_USERNAME/github-sync-demo.git cloned_project
cd ~/cloned_project
git log --oneline

# Make changes in the cloned copy and push
echo "New line added from secondary environment." >> README.md
git add README.md
git commit -m "docs: Update README from secondary workspace"
git push

# Pull remote updates into the primary workspace
cd ~/github-sync-demo
git pull origin main
cat README.md
git log --oneline
