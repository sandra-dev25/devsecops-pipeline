#!/bin/bash

# Build Server Setup

if [ "$EUID" -ne 0 ]; then
    echo "Please run this script with sudo privileges."
    exit 1
fi

apt-get update

# Install required build tools
apt-get install -y openjdk-21-jdk maven docker.io wget

# Add Trivy repository
if [ ! -f /etc/apt/sources.list.d/trivy.list ]; then
    wget -qO - https://aquasecurity.github.io/trivy-repo/deb/public.key \
        | gpg --dearmor -o /usr/share/keyrings/trivy.gpg

    echo "deb [signed-by=/usr/share/keyrings/trivy.gpg] https://aquasecurity.github.io/trivy-repo/deb $(lsb_release -sc) main" \
        > /etc/apt/sources.list.d/trivy.list
fi

apt-get update
apt-get install -y trivy

systemctl enable --now docker

echo "Build server setup completed successfully."
