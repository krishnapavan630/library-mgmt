#!/bin/bash

#############################################################
# Author: Krishna Pavan
# Date: 05/12/2026
# These installation scripts are used while testing the project on an amazon linux ami pass this as a userdata to the EC2
# version: 1.0.1
#############################################################

set -e

echo "===== Updating packages ====="
dnf update -y

echo "===== Installing required packages ====="
dnf install -y \
    git \
    tree \
    docker \
    nodejs24 \
    java-17-amazon-corretto \
    maven

echo "===== Starting Docker ====="
systemctl enable --now docker

echo "===== Installing Docker Compose Plugin ====="
mkdir -p /usr/libexec/docker/cli-plugins

curl -SL \
https://github.com/docker/compose/releases/latest/download/docker-compose-linux-x86_64 \
-o /usr/libexec/docker/cli-plugins/docker-compose

chmod +x /usr/libexec/docker/cli-plugins/docker-compose

echo "===== Installing Docker Buildx ====="
curl -SL \
https://github.com/docker/buildx/releases/download/v0.30.1/buildx-v0.30.1.linux-amd64 \
-o /usr/libexec/docker/cli-plugins/docker-buildx

chmod +x /usr/libexec/docker/cli-plugins/docker-buildx

echo "===== Configuring Environment ====="
hostnamectl set-hostname workplace
timedatectl set-timezone Asia/Kolkata

echo "===== Installing K8s ====="
curl -LO "https://dl.k8s.io/release/$(curl -L -s https://dl.k8s.io/release/stable.txt)/bin/linux/amd64/kubectl"
chmod +x kubectl
mv kubectl /usr/local/bin


echo "===== Installing eksctl ====="
# for ARM systems, set ARCH to: `arm64`
ARCH=amd64
PLATFORM=$(uname -s)_$ARCH

curl -sLO "https://github.com/eksctl-io/eksctl/releases/latest/download/eksctl_$PLATFORM.tar.gz"

tar -xzf eksctl_$PLATFORM.tar.gz -C /tmp && rm eksctl_$PLATFORM.tar.gz

sudo install -m 0755 /tmp/eksctl /usr/local/bin && rm /tmp/eksctl

echo "===== Versions ====="
git --version
tree --version
docker --version
docker compose version
docker buildx version
node -v
npm -v
java --version
mvn --version
kubectl version --client
eksctl version

echo
echo "===== Host Information ====="
hostname
date

echo
echo "===== Setup Complete ====="
