#!/bin/bash

set -e

# Fix apt issues and update system
echo "Fixing apt system..."
sudo apt-get clean
sudo rm -rf /var/lib/apt/lists/*
sudo mkdir -p /var/lib/apt/lists/partial
sudo apt-get clean

# Add Debian backports for additional packages (e.g., btop)
echo "Adding Debian backports repository..."
echo "deb http://deb.debian.org/debian bookworm-backports main" | sudo tee /etc/apt/sources.list.d/backports.list

echo "Updating package lists..."
sudo apt-get update
echo "Upgrading system packages..."
sudo apt-get upgrade -y

# Install basic text tools
sudo apt-get install -y \
  curl \
  openssh-client \
  vim \
  openssl \
  btop \
  htop \
  dnsutils \
  netcat-openbsd \
  python3 \
  python3-pip

# Install btop from backports
sudo apt-get install -y -t bookworm-backports btop

# Setup locale before Azure CLI installation
echo "Configuring Polish locale..."
sudo apt-get install -y locales >/dev/null 2>&1
sudo sed -i 's/# pl_PL.UTF-8 UTF-8/pl_PL.UTF-8 UTF-8/' /etc/locale.gen
sudo locale-gen pl_PL.UTF-8 >/dev/null 2>&1
sudo update-locale LANG=pl_PL.UTF-8 LC_ALL=pl_PL.UTF-8 LANGUAGE=pl_PL:pl:en >/dev/null 2>&1 || true
sudo timedatectl set-timezone Europe/Warsaw >/dev/null 2>&1 || true
echo "Locale configuration completed"

# Install Azure CLI
curl -sL https://aka.ms/InstallAzureCLIDeb | sudo bash

# Setup SSH key for packer user
mkdir -p ~/.ssh
chmod 700 ~/.ssh
echo "$SSH_PUBLIC_KEY" >> ~/.ssh/authorized_keys
chmod 600 ~/.ssh/authorized_keys

# Logowanie
sudo sh -c 'echo "Minimal jump-host initialized at $(date)" >> /var/log/jump-host.log'
