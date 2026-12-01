#!/bin/bash
# Task 2: Set up version control using Git (Init, Stage, Commit, Branch, Merge, Push)

# 1. Initialize Git repository
git init
git status

# 2. Stage and commit initial files
git add .
git commit -m "Initial commit: Add application source and Jenkinsfile"

# 3. Create and switch to a feature branch
git checkout -b feature/health-endpoint
echo "# Feature update" >> README.md
git add README.md
git commit -m "feat: update README in feature branch"

# 4. Switch back to main and merge feature branch
git checkout main
git merge feature/health-endpoint -m "Merge branch 'feature/health-endpoint' into main"

# 5. View commit history graph
git log --oneline --graph --all

# 6. Link remote GitHub repository and push
# git remote add origin https://github.com/<USERNAME>/devops-lab1-cicd-combined.git
# git branch -M main
# git push -u origin main
