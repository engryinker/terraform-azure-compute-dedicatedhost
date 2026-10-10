data "azurerm_resource_group" "this" {
  name = var.resource_group_name
}

module "host_group" {
  source   = "Azure/avm-res-compute-hostgroup/azurerm"
  version  = "0.2.0"
  for_each = var.host_groups

  location                    = var.location
  resource_group_name         = var.resource_group_name
  tags                        = coalesce(each.value.tags, var.tags)
  enable_telemetry            = coalesce(each.value.enable_telemetry, var.enable_telemetry)
  zone                        = each.value.zone
  automatic_placement_enabled = each.value.automatic_placement_enabled
  dedicated_hosts             = each.value.dedicated_hosts
  dedicated_host_group_name   = each.value.dedicated_host_group_name
  platform_fault_domain_count = each.value.platform_fault_domain_count
}
