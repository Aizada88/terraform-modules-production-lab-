locals {
  workspace_name = terraform.workspace

  instance_type = lookup(
    var.instance_type_by_workspace,
    terraform.workspace,
    var.instance_type_by_workspace["default"]
  )

  common_tags = {
    Project     = var.project_name
    Environment = local.workspace_name
    ManagedBy   = "Terraform"
  }
}
