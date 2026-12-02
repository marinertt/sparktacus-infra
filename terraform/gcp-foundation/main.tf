module "project_services" {
  for_each = var.project_services
  source   = "../modules/gcp_project_services"

  project_id = each.key
  services   = each.value
}

module "project_iam_members" {
  for_each = var.project_iam_members
  source   = "../modules/gcp_project_iam_members"

  project_id = each.key
  bindings   = each.value
}

resource "google_storage_bucket" "terraform_state" {
  project                     = var.terraform_state_project_id
  name                        = var.terraform_state_bucket_name
  location                    = var.terraform_state_bucket_location
  storage_class               = "STANDARD"
  uniform_bucket_level_access = true
  public_access_prevention    = "enforced"
  versioning {
    enabled = true
  }

  deletion_policy = "PREVENT"
  force_destroy   = false

  lifecycle {
    prevent_destroy = true
  }
}
