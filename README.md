# Automating Deployment Pipelines with AWS ECS and Terraform

## Project Overview

This project demonstrates an automated deployment pipeline for a containerised Python Flask application running on **AWS ECS Fargate**.

The goal was to automate the journey from a code change to a live cloud deployment using **Docker, Terraform, GitHub Actions, Amazon ECR, ECS Fargate, and an Application Load Balancer**.

The project also applies modern cloud practices such as Infrastructure as Code, OIDC authentication, health checks, and automated deployment.

---

## Architecture

![AWS ECS Deployment Architecture](docs/aws-ecs-architecture.png)

### Deployment Flow

```text
Developer
    │
    │ git push
    ▼
GitHub Actions
    │
    ├── Authenticate to AWS using OIDC
    ├── Build Docker image
    ├── Push image to Amazon ECR
    └── Trigger ECS deployment
             │
             ▼
      AWS ECS Fargate
             │
             ▼
Application Load Balancer
             │
             ▼
          End User
```

---

## Technologies Used

- Python
- Flask
- Gunicorn
- Docker
- Terraform
- GitHub Actions
- Amazon ECR
- Amazon ECS Fargate
- Application Load Balancer
- AWS IAM
- OIDC authentication
- Linux

---

## Project Structure

```text
.
├── app/
│   ├── app.py
│   ├── requirements.txt
│   └── README.md
├── infra/
│   ├── main.tf
│   ├── provider.tf
│   └── outputs.tf
├── .github/
│   └── workflows/
│       └── deploy.yml
├── docs/
│   └── aws-ecs-architecture.png
├── Dockerfile
├── .dockerignore
├── .gitignore
└── README.md
```

---

## What I Built

- Containerised a Python Flask application with Docker
- Provisioned AWS infrastructure using Terraform
- Created an ECS cluster, task definition, and Fargate service
- Configured Amazon ECR for Docker image storage
- Added an Application Load Balancer and health checks
- Built a GitHub Actions CI/CD workflow
- Used OIDC authentication instead of long-lived AWS credentials
- Automated deployment after pushes to the `main` branch

---

## Application

The Flask application exposes two endpoints:

```text
/          Returns a JSON response
/health    Returns {"status":"ok"}
```

Example health check:

```bash
curl http://localhost:8080/health
```

Expected response:

```json
{"status":"ok"}
```

---

## Running Locally

```bash
cd app
pip install -r requirements.txt
python app.py
```

Test the application:

```bash
curl http://localhost:8080/health
```

---

## Running with Docker

Build the image:

```bash
docker build -t ecs-demo .
```

Run the container:

```bash
docker run --rm -p 8080:8080 ecs-demo
```

Test the container:

```bash
curl http://localhost:8080/health
```

---

## Infrastructure

Terraform provisions:

- ECS cluster
- ECS Fargate service
- Task definition
- Amazon ECR repository
- Application Load Balancer
- Target group
- Security groups
- IAM roles
- Networking resources

Deploy the infrastructure:

```bash
cd infra
terraform init
terraform validate
terraform plan
terraform apply
```

---

## CI/CD Pipeline

Every push to `main` triggers GitHub Actions.

The workflow:

1. Authenticates to AWS using OIDC
2. Builds the Docker image
3. Pushes the image to Amazon ECR
4. Triggers a new ECS deployment

Workflow file:

```text
.github/workflows/deploy.yml
```

---

## Deployment Validation

The deployed application can be checked through the Application Load Balancer:

```bash
curl http://<alb-dns-name>/health
```

Expected response:

```json
{"status":"ok"}
```

---

## Challenges Solved

- Docker image architecture mismatch
- ECS task deployment failures
- IAM and OIDC permission issues
- Application Load Balancer 502 and 503 errors
- Health check failures
- Port mapping issues
- Security group configuration

These issues strengthened my understanding of cloud networking, IAM, container deployment, CI/CD, and structured troubleshooting.

---

## Future Improvements

- HTTPS with AWS Certificate Manager
- Route 53 custom domain
- Terraform remote state
- CloudWatch monitoring and alerting
- Image vulnerability scanning
- ECS auto scaling
- Automated rollback
- Load testing
