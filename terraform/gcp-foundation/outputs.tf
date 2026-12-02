output "enabled_services" {
  description = "APIs managed for each GCP project."
  value = {
    for project_id, module in module.project_services :
    project_id => module.enabled_services
  }
}

output "project_iam_members" {
  description = "IAM role/member pairs managed for each GCP project."
  value = {
    for project_id, module in module.project_iam_members :
    project_id => module.managed_members
  }
}
