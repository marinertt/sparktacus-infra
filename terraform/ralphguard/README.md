# RalphGuard infrastructure

This Terraform root owns long-lived GCP resources for the RalphGuard app:

- Artifact Registry Docker repository
- Secret Manager secret containers (not secret values or versions)
- Runtime service account and secret-level accessor IAM
- Initial, publicly invokable Cloud Run service using Google's hello container

The app's Dockerfile, build/push workflow, runtime environment values, and
subsequent Cloud Run revisions belong in the RalphGuard application repository.
Terraform ignores changes to the service image and container environment so an
app deployment is not rolled back by a later infrastructure apply. Terraform
continues to own the service's baseline settings and IAM.

Defaults match the dev deployment script: project `ralphguard-2026`, region
`us-east1`, service `ralphguard-dev`, and runtime service account
`ralphguard-run`. The service scales to zero while idle. Public invocation is
enabled for this dev service; review that policy before reusing this stack for
production.

## Apply order

1. In `terraform/gcp-foundation`, add this project's required APIs to
   `project_services` using `terraform.tfvars.example` as a starting point.
   Initialize with the shared GCS backend and apply after reviewing the plan.
2. Initialize this root with the same backend bucket and its own state prefix.
3. Review the plan. The project and required APIs must already exist/be enabled.
4. Apply to create the repository, secrets, service account, IAM, and placeholder
   service.

Example:

```sh
terraform init \
  -backend-config="bucket=YOUR_STATE_BUCKET" \
  -backend-config="prefix=ralphguard-infra"
terraform plan
terraform apply
```

The secrets start without versions. Add secret values through the approved
secret-management workflow; never put secret values in `.tfvars` or Terraform
state. The app deployment workflow can then build and push to the Artifact
Registry repository and deploy a new revision with `gcloud run deploy` or
GitHub Actions.

The image repository URI is
`us-east1-docker.pkg.dev/ralphguard-2026/ralphguard`. Grant the app's CI
identity `roles/artifactregistry.writer` for this repository and the required
Cloud Run deployment permissions separately; the runtime service account is
not the image-publishing identity.

Cloud SQL and application storage are intentionally not provisioned until
their connectivity, sizing, retention, and access requirements are defined.
This infrastructure repo owns those resources when they are needed; the app
repo only consumes them.
