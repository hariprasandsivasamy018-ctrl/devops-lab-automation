
#!/bin/bash
set -euxo pipefail

# Update system
dnf update -y

# Install Java 21, Git and Docker
dnf install -y java-21-amazon-corretto git docker wget

# Install Jenkins repository
wget -O /etc/yum.repos.d/jenkins.repo \
  https://pkg.jenkins.io/redhat-stable/jenkins.repo

rpm --import https://pkg.jenkins.io/redhat-stable/jenkins.io-2023.key

# Install Jenkins
dnf install -y jenkins

# Start Docker
systemctl enable docker
systemctl start docker

# Allow Jenkins to use Docker
usermod -aG docker jenkins

# Start Jenkins
systemctl enable jenkins
systemctl start jenkins
