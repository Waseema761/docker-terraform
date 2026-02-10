#!/bin/bash
set -e

# Update system
dnf update -y

# Install Docker (Amazon Linux 2023 way)
dnf install -y docker

# Start & enable Docker
systemctl start docker
systemctl enable docker

# Add ec2-user to docker group (optional but good)
usermod -aG docker ec2-user

# Login to ECR
aws ecr get-login-password --region ${AWS_REGION} \
| docker login --username AWS --password-stdin ${ECR_URL}

# Run container
docker run -d -p 80:80 ${ECR_URL}:latest
