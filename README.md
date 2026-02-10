# Cloud Microservice Deployment using Terraform

## Overview
This project demonstrates the deployment of a simple microservice on a cloud environment using Terraform.  
The focus of this task is **cloud infrastructure provisioning**, not application complexity.

The microservice is a containerized web server that serves a static HTML page.  
It is deployed on a single virtual machine and accessed **only through an internal Load Balancer**, following security best practices.

---

## Objectives
- Understand cloud compute deployment using Terraform
- Provision cloud infrastructure in a clean and modular way
- Deploy a containerized application on a virtual machine
- Restrict direct internet access to the service
- Allow controlled SSH access for administration

---

## Architecture
- Dockerized web application (Nginx)
- Docker image stored in a container registry
- Virtual Private Cloud (VPC) with public and private subnets
- EC2 instance running Docker in a private subnet
- Internal Application Load Balancer
- Security Groups for controlled access

---

## Key Security Considerations
- The application is **not publicly accessible**
- Only the Load Balancer can reach the application
- SSH access is restricted to a specific IP address
- No hardcoded secrets are stored in the repository

---

## Tools & Technologies
- Terraform
- AWS (EC2, VPC, ALB, ECR)
- Docker
- Nginx
- Git & GitHub

---

## Project Status
🚧 Infrastructure and application code under active development.
