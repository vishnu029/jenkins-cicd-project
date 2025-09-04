#!/bin/bash

echo "🚀 Jenkins CI/CD Setup Script"
echo "============================="

# Install Jenkins (Ubuntu/Debian)
echo "📦 Installing Jenkins..."
wget -q -O - https://pkg.jenkins.io/debian-stable/jenkins.io.key | sudo apt-key add -
sudo sh -c 'echo deb https://pkg.jenkins.io/debian-stable binary/ > /etc/apt/sources.list.d/jenkins.list'
sudo apt-get update
sudo apt-get install -y jenkins

# Install Docker
echo "🐳 Installing Docker..."
curl -fsSL https://get.docker.com -o get-docker.sh
sudo sh get-docker.sh
sudo usermod -aG docker jenkins

# Install kubectl
echo "☸️ Installing kubectl..."
curl -LO "https://dl.k8s.io/release/$(curl -L -s https://dl.k8s.io/release/stable.txt)/bin/linux/amd64/kubectl"
sudo install -o root -g root -m 0755 kubectl /usr/local/bin/kubectl

# Start Jenkins
echo "🔧 Starting Jenkins..."
sudo systemctl start jenkins
sudo systemctl enable jenkins

echo "✅ Setup complete!"
echo ""
echo "📋 Next steps:"
echo "1. Access Jenkins at http://localhost:8080"
echo "2. Get initial admin password: sudo cat /var/lib/jenkins/secrets/initialAdminPassword"
echo "3. Install suggested plugins"
echo "4. Configure credentials:"
echo "   - dockerhub-credentials (Docker Hub username/password)"
echo "   - ec2-ssh-key (SSH private key for EC2)"
echo "   - kubeconfig (Kubernetes config file)"
echo "5. Create a new pipeline job pointing to your repository"
