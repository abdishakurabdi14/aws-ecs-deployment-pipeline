# Automating Deployment Pipelines with AWS ECS and Terraform

## Project Overview

This project implements an automated cloud deployment pipeline for a containerised Python web application using AWS ECS, Docker, Terraform, Amazon ECR, and GitHub Actions.

The aim of the project is to demonstrate how Infrastructure as Code, containerisation, and CI/CD automation can improve deployment reliability, reproducibility, and maintainability.

## Technologies Used

- Python / Flask
- Docker
- Amazon ECR
- Amazon ECS Fargate
- Application Load Balancer
- Terraform
- GitHub Actions
- OIDC authentication for AWS access

## Project Structure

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
    ├── Dockerfile
    ├── .dockerignore
    ├── .gitignore
    └── README.md

## Application

The application is a lightweight Flask web service with two main endpoints:

    /         Returns a simple JSON message
    /health   Returns {"status":"ok"} for health-check validation

Example health-check request:

    curl http://localhost:8080/health

Expected response:

    {"status":"ok"}

## Running Locally

Install dependencies:

    cd app
    pip install -r requirements.txt
    python app.py

Then test the health endpoint:

    curl http://localhost:8080/health

## Running with Docker

Build the image:

    docker build -t ecs-demo .

Run the container:

    docker run --rm -p 8080:8080 ecs-demo

Test the container:

    curl http://localhost:8080/health

Expected response:

    {"status":"ok"}

## Infrastructure

Terraform is used to provision the AWS infrastructure, including:

- ECS cluster
- ECS Fargate service
- Task definition
- Application Load Balancer
- Target group
- Security groups

To deploy infrastructure:

    cd infra
    terraform init
    terraform validate
    terraform apply

## CI/CD Pipeline

GitHub Actions is used to automate deployment. On push to the `main` branch, the workflow:

1. Authenticates to AWS using OIDC
2. Builds the Docker image
3. Pushes the image to Amazon ECR
4. Forces a new ECS deployment

Workflow file:

    .github/workflows/deploy.yml

## Deployment Validation

The deployed application can be validated using the Application Load Balancer endpoint:

    curl http://<alb-dns-name>/health

Expected response:

    {"status":"ok"}

A successful CI/CD deployment can also be confirmed by changing the application response, pushing the change to GitHub, waiting for the GitHub Actions workflow to complete, and then checking the live ALB endpoint.

## Notes

Some production-grade improvements, such as HTTPS with ACM, Route53 domain configuration, Terraform remote state, image scanning, and load testing, are identified as future improvements.
