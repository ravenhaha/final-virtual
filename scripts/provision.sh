#!/usr/bin/env bash
set -euo pipefail

export DEBIAN_FRONTEND=noninteractive

if ! id student >/dev/null 2>&1; then
  useradd -m -s /bin/bash student
  usermod -aG sudo student
  echo "student ALL=(ALL) NOPASSWD:ALL" >/etc/sudoers.d/student
  chmod 0440 /etc/sudoers.d/student
fi

install -d -m 0700 -o student -g student /home/student/.ssh
cp /home/vagrant/.ssh/authorized_keys /home/student/.ssh/authorized_keys
chown student:student /home/student/.ssh/authorized_keys
chmod 0600 /home/student/.ssh/authorized_keys

apt-get update
apt-get install -y ca-certificates curl gnupg lsb-release ufw

install -m 0755 -d /etc/apt/keyrings
if [ ! -f /etc/apt/keyrings/docker.gpg ]; then
  curl -fsSL https://download.docker.com/linux/ubuntu/gpg | gpg --dearmor -o /etc/apt/keyrings/docker.gpg
  chmod a+r /etc/apt/keyrings/docker.gpg
fi

if [ ! -f /etc/apt/sources.list.d/docker.list ]; then
  . /etc/os-release
  echo "deb [arch=$(dpkg --print-architecture) signed-by=/etc/apt/keyrings/docker.gpg] https://download.docker.com/linux/ubuntu ${VERSION_CODENAME} stable" >/etc/apt/sources.list.d/docker.list
fi

apt-get update
apt-get install -y docker-ce docker-ce-cli containerd.io docker-buildx-plugin docker-compose-plugin

usermod -aG docker vagrant
usermod -aG docker student

ufw --force reset
ufw default deny incoming
ufw default allow outgoing
ufw allow 22/tcp
ufw allow 80/tcp
ufw --force enable

cd /vagrant
docker compose up -d
