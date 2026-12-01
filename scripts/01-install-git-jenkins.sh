#!/bin/bash
# Task 1: Install and configure Git and Jenkins on Ubuntu Linux

# 1. Update system packages
sudo apt update && sudo apt upgrade -y

# 2. Install Git and verify version
sudo apt install -y git
git --version

# 3. Configure global Git user name and email
git config --global user.name "K Nikhil"
git config --global user.email "knikhil@example.com"
git config --global init.defaultBranch main
git config --list

# 4. Install Java (OpenJDK 17 prerequisite for Jenkins)
sudo apt install -y fontconfig openjdk-17-jre
java -version

# 5. Add Jenkins repository key and install Jenkins
sudo wget -O /usr/share/keyrings/jenkins-keyring.asc \
  https://pkg.jenkins.io/debian-stable/jenkins.io-2023.key
echo "deb [signed-by=/usr/share/keyrings/jenkins-keyring.asc]" \
  https://pkg.jenkins.io/debian-stable binary/ | sudo tee \
  /etc/apt/sources.list.d/jenkins.list > /dev/null

sudo apt update
sudo apt install -y jenkins

# 6. Enable, start, and verify Jenkins service
sudo systemctl enable jenkins
sudo systemctl start jenkins
sudo systemctl status jenkins --no-pager
