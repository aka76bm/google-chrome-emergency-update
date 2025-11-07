#!/bin/bash
# Chrome Emergency Update Script for Linux

echo "Chrome Emergency Update Tool"
echo "============================"

# Detect distribution
if command -v apt-get &> /dev/null; then
    # Debian/Ubuntu
    echo "Detected Debian/Ubuntu based system"
    sudo apt-get update
    sudo apt-get install --only-upgrade google-chrome-stable
elif command -v yum &> /dev/null; then
    # RHEL/CentOS
    echo "Detected RHEL/CentOS based system"
    sudo yum update google-chrome-stable
elif command -v dnf &> /dev/null; then
    # Fedora
    echo "Detected Fedora based system"
    sudo dnf update google-chrome-stable
else
    echo "Unsupported package manager"
    exit 1
fi

echo "Update completed. Please restart Chrome."
