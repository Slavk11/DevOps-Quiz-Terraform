# DevOps-Quiz-Terraform

Infrastructure as Code for the [DevOps-Quiz](https://github.com/Slavk11/DevOps-Quiz)
platform. This repository provisions **everything the platform runs on** —
from an empty cloud account to a ready-to-deploy Kubernetes cluster:

- ☁️ Cloud network (VPC, subnets, security groups)
- ⎈ Kubernetes cluster + node pools
- 🪣 S3 buckets (application assets, widget static bundle, Terraform state)
- 🔐 Service accounts / IAM roles with least-privilege access

> Application delivery lives in
> [DevOps-Quiz-Charts](https://github.com/Slavk11/DevOps-Quiz-Charts);
> this repo ends where `kubectl` begins.

## Structure

```
.
├── modules/                # reusable building blocks
│   ├── network/            # VPC, subnets, routing, security groups
│   ├── kubernetes/         # cluster, node pools, cluster service accounts
│   └── s3/                 # buckets, access policies
├── environments/
│   ├── prod/               # production — full-size cluster
│   └── dev/                # dev/staging — smaller footprint
├── backend.tf              # remote state configuration
├── providers.tf
└── variables.tf
```

Each environment is a thin composition of the same modules with its own
variables — no copy-pasted resources between environments.

## State management

- **Remote state** stored in an S3 bucket (created once, manually or via the
  bootstrap step below)
- **State locking** enabled — concurrent `apply` runs are blocked
- State is separated per environment: `prod` and `dev` never share a state file

## Usage

### Prerequisites

- Terraform >= 1.5
- Cloud CLI configured with credentials (never committed — see below)

### Deploy

```bash
cd environments/prod

terraform init          # connects to remote state
terraform plan          # review the changes
terraform apply         # ~10–15 min to a ready cluster
```

### Get cluster access

```bash
# after apply — kubeconfig for the new cluster
terraform output -raw kubeconfig > ~/.kube/devops-quiz-prod.yaml
export KUBECONFIG=~/.kube/devops-quiz-prod.yaml
kubectl get nodes
```

### Destroy

```bash
terraform destroy       # tears down the environment completely
```

## Secrets & credentials

Nothing sensitive is stored in this repository:

- Cloud credentials come from environment variables / CLI profile
- All secret values are passed via `TF_VAR_*` or a git-ignored `*.tfvars`
- The repo history is scanned with `gitleaks` before every push

## Design decisions

- **Modules over monolith** — network, cluster and storage are independent
  modules; each can be reused or replaced without touching the others
- **Environment parity** — dev is a scaled-down copy of prod built from the
  same modules, so infrastructure changes are tested before reaching prod
- **No ClickOps** — every resource in the cloud account exists in this repo;
  manual changes are treated as drift and reverted by the next `apply`

---

Part of the **[DevOps-Quiz](https://github.com/Slavk11/DevOps-Quiz)** platform ·
[Charts](https://github.com/Slavk11/DevOps-Quiz-Charts) ·
[CI library](https://github.com/Slavk11/DevOps-Quiz-CI-Lib) ·
[GitLab Runner](https://github.com/Slavk11/DevOps-Quiz-Gitlab-Runner) ·
[Frontend](https://github.com/Slavk11/DevOps-Quiz-Frontend)
