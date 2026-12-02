variable "project_id" {
  description = "GCP project whose APIs are managed."
  type        = string
}

variable "services" {
  description = "Set of Google APIs to enable."
  type        = set(string)
}
