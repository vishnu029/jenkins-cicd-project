# Jenkins CI/CD Pipeline Project

## Overview
Complete Jenkins CI/CD pipeline for a Node.js application with Docker containerization and deployment to EC2/Kubernetes.

## Project Structure
```
jenkins-cicd-project/
├── Jenkinsfile              # Jenkins pipeline configuration
├── Dockerfile              # Container build instructions
├── app.js                  # Node.js application
├── app.test.js             # Unit tests
├── package.json            # Node.js dependencies
├── k8s-deployment.yaml     # Kubernetes deployment
├── docker-compose.yml      # Local testing
├── setup-jenkins.sh        # Jenkins installation script
└── README.md              # This file
```

## Pipeline Stages
1. **Checkout**: Pull code from repository
2. **Install Dependencies**: npm ci
3. **Run Unit Tests**: Jest test suite
4. **Build Docker Image**: Create container image
5. **Push to Docker Hub**: Upload to registry
6. **Deploy to EC2**: SSH deployment
7. **Deploy to Kubernetes**: kubectl apply

## Quick Start

### 1. Local Testing
```bash
npm install
npm test
npm start
```

### 2. Docker Testing
```bash
docker build -t jenkins-cicd-app .
docker run -p 3000:3000 jenkins-cicd-app
```

### 3. Jenkins Setup
```bash
./setup-jenkins.sh
```

## Jenkins Configuration

### Required Plugins
- Docker Pipeline
- Kubernetes CLI
- SSH Agent
- Slack Notification

### Required Credentials
- `dockerhub-credentials`: Docker Hub username/password
- `ec2-ssh-key`: SSH private key for EC2 access
- `kubeconfig`: Kubernetes cluster configuration

### Pipeline Configuration
1. Create new Pipeline job in Jenkins
2. Point to your Git repository
3. Set branch to `main` for production deployments
4. Pipeline will auto-trigger on code commits

## Deployment Targets

### EC2 Deployment
- Pulls latest Docker image
- Stops existing container
- Runs new container on port 80

### Kubernetes Deployment
- Updates deployment with new image tag
- Performs rolling update
- Exposes service via LoadBalancer

## API Endpoints
- `GET /`: Application info
- `GET /health`: Health check
- `GET /api/users`: Sample data

## Environment Variables
- `PORT`: Application port (default: 3000)
- `NODE_ENV`: Environment mode

## Monitoring
- Docker healthcheck included
- Kubernetes liveness/readiness probes
- Slack notifications for pipeline status
