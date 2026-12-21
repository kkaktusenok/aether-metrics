#!/bin/bash
dnf update -y
dnf install -y docker
systemctl start docker
systemctl enable docker
usermod -aG docker ec2-user

docker run -d \
  --name aether-agent \
  --pid host \
  --restart always \
  -e DISCORD_TOKEN='${discord_token}' \
  banemen/aether-monitor:latest
