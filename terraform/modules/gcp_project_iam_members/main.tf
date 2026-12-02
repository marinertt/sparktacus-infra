locals {
  project_iam_members = {
    for item in flatten([
      for binding_name, binding in var.bindings : [
        for member in binding.members : {
          key    = "${binding_name}/${member}"
          role   = binding.role
          member = member
        }
      ]
    ]) : item.key => item
  }
}

resource "google_project_iam_member" "member" {
  for_each = local.project_iam_members

  project = var.project_id
  role    = each.value.role
  member  = each.value.member
}
