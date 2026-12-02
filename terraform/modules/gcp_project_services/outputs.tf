output "enabled_services" {
  description = "Google APIs managed by this module."
  value       = keys(google_project_service.enabled)
}
