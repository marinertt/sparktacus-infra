# Shared GCP foundation

This state is the single owner for shared Google API enablement and additive
project IAM grants. The reusable modules live in `terraform/modules/`. App
stacks should consume these shared resources rather than declaring the same
`google_project_service` or project IAM member in their own state.

It also manages the dedicated GCS Terraform state bucket. The bucket has
uniform access, public access prevention, object versioning, and both Terraform
deletion protections enabled. It must be bootstrapped once before this backend
can initialize, then imported into this foundation state; do not destroy it.

For a new setup, bootstrap the backend bucket once before `terraform init`:

```sh
gcloud storage buckets create gs://ralphguard-2026-tfstate \
  --project=ralphguard-2026 \
  --location=us-east1 \
  --uniform-bucket-level-access \
  --public-access-prevention
gcloud storage buckets update gs://ralphguard-2026-tfstate --versioning
```

After initializing this root, import the bucket so this foundation state
manages and protects it:

```sh
terraform import -var-file=terraform.tfvars.example \
  google_storage_bucket.terraform_state \
  ralphguard-2026/ralphguard-2026-tfstate
```

Use the API list required for each project in an untracked `.tfvars` file.
[`terraform.tfvars.example`](terraform.tfvars.example) shows the APIs needed
for the RalphGuard project:

```hcl
project_services = {
  "ralphguard-2026" = [
    "artifactregistry.googleapis.com",
    "cloudbuild.googleapis.com",
    "iam.googleapis.com",
    "run.googleapis.com",
    "secretmanager.googleapis.com",
  ]
}
```

`project_iam_members` is optional and uses `google_project_iam_member`, so it
adds only the specified role/member pairs without replacing other project IAM
members. Example:

```hcl
project_iam_members = {
  "talkie-da55f" = {
    "runtime-secret-reader" = {
      role    = "roles/secretmanager.secretAccessor"
      members = ["serviceAccount:runtime@talkie-da55f.iam.gserviceaccount.com"]
    }
  }
}
```

Only put grants here when they are intentionally shared or centrally governed.
Keep app-specific runtime identities and secret access in their app stacks.

If a resource is already managed in another stack, migrate its state into this
stack before applying here; do not let two states own the same API or IAM
member. Add a project to `project_services` here before provisioning resources that
depend on its APIs. This stack operates on existing projects; project creation
and billing attachment require explicit organization and billing decisions.
It does not yet create/import GCP projects; the RalphGuard project already
exists and is supplied as an input.

Create a GCS state bucket first, then initialize with a unique prefix:

```sh
terraform init \
  -backend-config="bucket=YOUR_TERRAFORM_STATE_BUCKET" \
  -backend-config="prefix=gcp-foundation"
terraform plan
```
