#!/bin/bash
set -euxo pipefail

# Update system and install prerequisites
dnf update -y
dnf install -y java-21-amazon-corretto git docker wget awscli-2

# Install Jenkins repository
wget -O /etc/yum.repos.d/jenkins.repo \
  https://pkg.jenkins.io/redhat-stable/jenkins.repo

rpm --import https://pkg.jenkins.io/redhat-stable/jenkins.io-2023.key

# Install Jenkins
dnf install -y jenkins

# Configure Jenkins plugins
mkdir -p /var/lib/jenkins
echo '${plugins_b64}' | base64 -d > /tmp/plugins.txt
jenkins-plugin-cli --plugin-file /tmp/plugins.txt

# Configure Jenkins Configuration as Code
echo '${jenkins_yaml_b64}' | base64 -d > /var/lib/jenkins/jenkins.yaml
chown jenkins:jenkins /var/lib/jenkins/jenkins.yaml
chmod 600 /var/lib/jenkins/jenkins.yaml

mkdir -p /etc/systemd/system/jenkins.service.d

cat > /etc/systemd/system/jenkins.service.d/override.conf <<'EOF'
[Service]
Environment="CASC_JENKINS_CONFIG=/var/lib/jenkins/jenkins.yaml"
EOF

# Start Docker
systemctl enable docker
systemctl start docker

usermod -aG docker jenkins
systemctl restart docker

# Start Jenkins
systemctl daemon-reload
systemctl enable jenkins
systemctl start jenkins