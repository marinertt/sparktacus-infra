output "service_uri" {
  description = "Cloud Run URL for the initial RalphGuard service."
  value       = google_cloud_run_v2_service.application.uri
}

output "runtime_service_account" {
  description = "Service account used by the Cloud Run revision."
  value       = google_service_account.runtime.email
}

output "artifact_registry_repository" {
  description = "Artifact Registry repository URL for application images."
  value       = google_artifact_registry_repository.application.id
}

output "secret_ids" {
  description = "Secret Manager secret IDs created for RalphGuard; secret values are managed separately."
  value       = [for secret in google_secret_manager_secret.application : secret.secret_id]
}
