# Org naming & tagging standard (Azure Naming & Tagging Standard runbook v1.0).
# Names: terraform-azure-naming, or with name_override = true each entry's
#        own name field, used as is.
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

module "naming_host_groups" {
  source   = "git::https://github.com/engryinker/terraform-azure-naming.git?ref=v2.0.0"
  for_each = var.name_override ? {} : var.host_groups

  workload       = coalesce(each.value.workload, var.workload)
  env            = var.env
  location       = var.location
  instance       = coalesce(each.value.instance, var.instance)
  resource_types = ["dedicated_host_group"]
}

locals {
  host_groups_names = {
    for k, v in var.host_groups : k => var.name_override ? v.dedicated_host_group_name : module.naming_host_groups[k].names.dedicated_host_group
  }
  host_groups_tags = {
    for k, v in var.host_groups : k => merge(v.tags == null ? {} : v.tags, module.tags.tags, { for w in compact([v.workload]) : "workload" => w })
  }
}

locals {
  # Entries that break the name_override contract: a name set while names are
  # generated, or a name missing while names are taken as given.
  name_override_errors = concat(
    [for k, v in var.host_groups : "host_groups[\"${k}\"].dedicated_host_group_name" if(v.dedicated_host_group_name != null) != var.name_override],
  )
}
