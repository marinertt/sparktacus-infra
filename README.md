# sparktacus-infra

This repository is the infrastructure repo: Terraform owns long-lived GCP
resources, while each application repository owns its source, container build,
and frequent Cloud Run image revisions.

| Repository | Tooling | Owns | Change cadence |
| --- | --- | --- | --- |
| `sparktacus-infra` (`gcp-infra`) | Terraform | GCP project setup and APIs, Artifact Registry, Cloud SQL and Storage when needed, Secret Manager containers, service accounts/IAM, and initial Cloud Run services | Infrequent infrastructure changes |
| RalphGuard app repo | Docker + `gcloud` CLI or GitHub Actions | Application source and Dockerfile, image build/push, and Cloud Run revisions | Every app release |

## Terraform layout

- [`terraform/gcp-foundation/`](terraform/gcp-foundation/) centrally owns
  enabled APIs and explicitly configured additive project IAM grants.
- [`terraform/ralphguard/`](terraform/ralphguard/) provisions RalphGuard's
  Artifact Registry repository, Secret Manager secret containers, runtime
  service account and secret access, and a placeholder `ralphguard-dev` Cloud
  Run service in `ralphguard-2026` / `us-east1`.
- [`terraform/modules/`](terraform/modules/) contains reusable GCP modules.

The Cloud Run stack deliberately ignores app-owned image and container
environment changes, so later application deployments don't get rolled back by
Terraform. Terraform continues to own the service baseline, runtime identity,
IAM, and Artifact Registry. Do not manage the same resource from multiple
Terraform states.

## Applying infrastructure

Initialize each root with a unique prefix in an existing GCS state bucket, then
review the plan before applying:

```sh
cd terraform/gcp-foundation
terraform init -backend-config="bucket=YOUR_STATE_BUCKET" -backend-config="prefix=gcp-foundation"
terraform plan -var-file=terraform.tfvars.example
```

Apply the foundation first to enable required APIs. Then initialize and plan
`terraform/ralphguard` using the same bucket and a different prefix. See each
stack's README for inputs and order.

This repo does not build application images or publish Cloud Run revisions.
Keep credentials and secret values out of Terraform configuration and state;
create secret versions through an approved secret-management workflow.
