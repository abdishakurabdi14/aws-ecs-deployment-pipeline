#  ECS Demo App

A lightweight Python Flask application used as a deployment target for an
AWS ECS + Terraform + CI/CD project.

## Endpoints

- `/health` → returns `{"status":"ok"}`
- `/` → basic status message

## Run locally

```bash
pip install -r requirements.txt
python app.py

