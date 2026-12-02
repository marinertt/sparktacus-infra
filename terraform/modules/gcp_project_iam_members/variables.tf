variable "project_id" {
  description = "GCP project where the additive IAM members are managed."
  type        = string
}

variable "bindings" {
  description = "Map of named project roles to their members."
  type = map(object({
    role    = string
    members = set(string)
  }))
  default = {}
}
