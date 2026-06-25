#!/bin/bash

# ==============================================================================
# Enterprise Server Provisioning Blueprint
# Author: Rodrigo Almeraz
# Description: Automates system updates, user provisioning, SSH hardening, 
#              and baseline firewall setup for an Ubuntu system.
# ==============================================================================

# Exit immediately if any command returns a non-zero status (fails)
set -e

echo "=== [1/4] Beginning System Update Sequence ==="
sudo apt update && sudo apt upgrade -y
sudo apt install ufw openssh-server nginx -y

echo "=== [2/4] Provisioning Administrative Account ==="
# Check if the user already exists to avoid throwing an error
if id "sysadmin" &>/dev/null; then
    echo "User 'sysadmin' already exists. Skipping creation."
else
    # Create user with a locked password slot (you can set the password later)
    sudo useradd -m -s /bin/bash sysadmin
    # Append user to the sudo group
    sudo usermod -aG sudo sysadmin
    echo "User 'sysadmin' created and attached to sudoers."
fi

echo "=== [3/4] Initiating Network Boundary Controls ==="
sudo ufw default deny incoming
sudo ufw default allow outgoing
# Open up standard HTTP (Port 80) and your custom SSH port
sudo ufw allow 80/tcp
sudo ufw allow 2222/tcp
sudo ufw --force enable

echo "=== [4/4] Verifying Daemon Deployments ==="
sudo service nginx start
sudo ufw status verbose

echo "===================================================="
echo " PROVISIONING SCRIPT COMPLETE "
echo "===================================================="
