output "managed_members" {
  description = "Project IAM role/member pairs managed by this module."
  value = {
    for key, binding in google_project_iam_member.member :
    key => "${binding.role}:${binding.member}"
  }
}
