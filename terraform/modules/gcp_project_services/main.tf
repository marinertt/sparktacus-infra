resource "google_project_service" "enabled" {
  for_each           = var.services
  project            = var.project_id
  service            = each.value
  deletion_policy    = "ABANDON"
  disable_on_destroy = false
}
