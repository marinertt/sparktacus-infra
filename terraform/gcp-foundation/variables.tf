variable "project_services" {
  description = "Map of GCP project IDs to the APIs this foundation state owns."
  type        = map(set(string))
}

variable "terraform_state_project_id" {
  description = "Existing project that contains the GCS bucket used for Terraform remote state."
  type        = string
  default     = "ralphguard-2026"
}

variable "terraform_state_bucket_name" {
  description = "GCS bucket used for Terraform remote state."
  type        = string
  default     = "ralphguard-2026-tfstate"
}

variable "terraform_state_bucket_location" {
  description = "Location of the Terraform state bucket."
  type        = string
  default     = "us-east1"
}

variable "project_iam_members" {
  description = "Optional additive project IAM roles and members, keyed by project ID."
  type = map(map(object({
    role    = string
    members = set(string)
  })))
  default = {}
}
