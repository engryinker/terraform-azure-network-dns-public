# Org naming & tagging standard (Azure Naming & Tagging Standard runbook v1.0).
# Names: an entry's own `name` if set, otherwise terraform-azure-naming.
# Tags:  terraform-azure-tags, merged over the entry's own tags.

module "tags" {
  source = "git::https://github.com/engryinker/terraform-azure-tags.git?ref=v2.0.0"

  env              = var.env
  owner            = var.owner
  cost_center      = var.cost_center
  workload         = var.workload
  managed_by       = var.managed_by
  recommended_tags = var.recommended_tags
  additional_tags  = var.additional_tags
}

locals {
  dns_zones_tags = {
    for k, v in var.dns_zones : k => merge(v.tags == null ? {} : v.tags, module.tags.tags)
  }
}
