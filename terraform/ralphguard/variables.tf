variable "project_id" {
  description = "Existing GCP project in which to provision RalphGuard infrastructure."
  type        = string
  default     = "ralphguard-2026"
}

variable "region" {
  description = "Region for Artifact Registry and Cloud Run."
  type        = string
  default     = "us-east1"
}

variable "service_name" {
  description = "Initial placeholder Cloud Run service name."
  type        = string
  default     = "ralphguard-dev"
}

variable "artifact_registry_repository_id" {
  description = "Artifact Registry repository for application images."
  type        = string
  default     = "ralphguard"
}

variable "secret_ids" {
  description = "Secret Manager secret IDs to create. Terraform creates containers only, never secret versions or values."
  type        = set(string)
  default = [
    "ralphguard-install-key",
    "ralphguard-guardian-phone",
    "twilio-account-sid",
    "twilio-auth-token",
    "twilio-verify-service-sid",
  ]
}

variable "placeholder_image" {
  description = "Public hello-world container used for the initial Cloud Run service."
  type        = string
  default     = "us-docker.pkg.dev/cloudrun/container/hello"
}

variable "allow_unauthenticated_invocation" {
  description = "Grant allUsers Cloud Run invoker access for the dev service."
  type        = bool
  default     = true
}

variable "max_instance_count" {
  description = "Maximum Cloud Run instance count."
  type        = number
  default     = 3
}
