# Scalable Microservices-Based E-Commerce Platform

## Features

- Modular microservices (Node.js, Python, React)
- End-to-end CI/CD pipelines (GitHub Actions, ArgoCD)
- Containerized via Docker, orchestrated by Kubernetes
- Infrastructure provisioned via Terraform
- Monitoring (Prometheus, Grafana), Logging (Loki), Alerting (Alertmanager)
- Secrets managed (Vault/SealedSecrets)
- Security: Trivy, Snyk/SonarQube, RBAC
- Blue/Green & Canary deployments
- Chaos engineering with LitmusChaos

## Setup

1. Deploy infra with Terraform.
2. Build and push service images.
3. Apply K8s manifests & GitOps via ArgoCD.
4. Access Grafana dashboards, Prometheus metrics, Loki logs.
5. Run LitmusChaos experiments for resilience.

See each microservice repo for details.