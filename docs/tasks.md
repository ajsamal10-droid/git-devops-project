# DevOps Internship – Task Log

| Task | Topic | Repo |
|---|---|---|
| 1 | CI/CD with GitHub Actions + DockerHub | https://github.com/ajsamal10-droid/nodejs-demo-app |
| 2 | Jenkins pipeline (Jenkinsfile) | https://github.com/ajsamal10-droid/jenkins-cicd-pipeline |
| 3 | Terraform + Docker (IaC) | https://github.com/ajsamal10-droid/terraform-docker-iac |
| 4 | Git workflow (this repo) | https://github.com/ajsamal10-droid/git-devops-project |

## Task 1 – GitHub Actions
Workflow tests the Node.js app, builds a Docker image and pushes it to DockerHub on every push to `main`.

## Task 2 – Jenkins
Declarative Jenkinsfile with Checkout, Build, Test and Deploy stages; Poll SCM triggers it on each commit.

## Task 3 – Terraform
`main.tf` uses the Docker provider to pull nginx and run a container; init, plan, apply, state and destroy logs saved.

## Task 4 – Git
Branching (main, dev, feature), pull requests, tags and `.gitignore`, documented in the README.
