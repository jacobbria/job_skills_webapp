#!/bin/bash
# NgixCSE.sh

# 1. Non-interactive updates
export DEBIAN_FRONTEND=noninteractive
sudo apt-get update -y
sudo apt-get install -y nginx python3-pip python3-venv

# 2. Setup your app (Example: putting a simple HTML file)
echo "<h1>System Redeployed at $(date)</h1>" | sudo tee /var/www/html/index.html > /dev/null

# 3. Ensure Nginx is running
sudo systemctl enable nginx
sudo systemctl start nginx
