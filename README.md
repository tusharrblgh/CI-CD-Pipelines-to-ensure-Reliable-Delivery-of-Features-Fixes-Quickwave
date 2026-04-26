# Quickwave — CI/CD Pipelines to Ensure Reliable Delivery of Features & Fixes

Quickwave is a production-style DevSecOps project scaffold using AWS, Terraform, Docker, Kubernetes, Maven, Jenkins, GitHub Actions, GitLab CI, SonarQube, Trivy, Prometheus, Grafana, Datadog-ready hooks, Ansible and Bash.

## Included AWS Services
EC2, S3, VPC, IAM, Auto Scaling concept via HPA/ECS/EKS, CloudFront, SQS, SNS, RDS PostgreSQL, ECR, ECS, EKS, Lambda, Route53, ALB, CloudWatch Metrics/Alarms/Logs, API Gateway and CodeArtifact.

## Local Run
```bash
cd docker
docker compose up --build
curl http://localhost:8080/api/v1/health
```

## Build
```bash
cd app
mvn clean test package
```

## Docker
```bash
docker build -f docker/Dockerfile -t quickwave-api:local .
```

## Terraform Deployment
```bash
cd terraform/envs/dev
terraform init
terraform workspace new dev || terraform workspace select dev
terraform plan -var='db_password=ChangeMe123!'
terraform apply -var='db_password=ChangeMe123!'
```
Note: backend S3 bucket and DynamoDB lock table must exist first, or switch backend to local for lab use.

## Kubernetes Deployment
```bash
kubectl apply -k k8s/overlays/dev
kubectl -n quickwave get pods,svc,ingress,hpa
```

## CI/CD Flow
1. Developer commits feature/fix.
2. Pipeline runs Maven compile, unit tests and package.
3. SonarQube checks code quality.
4. Trivy scans filesystem and container image.
5. Docker multi-stage image is built.
6. Image is pushed to AWS ECR.
7. Kubernetes manifests deploy to EKS with rolling strategy.
8. HPA scales pods; ALB ingress exposes service.
9. CloudWatch, Prometheus, Grafana and Datadog monitor reliability.
10. SNS/Lambda/API Gateway provide delivery alerts and release hooks.

## Important Files
- `app/` Spring Boot API
- `docker/` Dockerfile and docker-compose
- `k8s/` Deployment, StatefulSet, Ingress, HPA, Kustomize overlays
- `terraform/` AWS modules and dev/prod envs
- `ci/` Jenkinsfile and GitLab CI
- `.github/workflows/` GitHub Actions pipeline
- `monitoring/` Prometheus and Grafana
- `ansible/` CI host bootstrap
- `scripts/` Bash automation

## Production Notes
Replace placeholder domain, AWS account ID, ECR URI, secrets and RDS password. Add ACM certificate, WAF, Secrets Manager, IRSA, External Secrets, Datadog agent, EKS managed node groups and backup policies before real production use.
