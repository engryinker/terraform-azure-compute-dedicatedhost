variable "resource_group_name" {
  description = "Name of the existing resource group to deploy every resource in this module call into. This module does not create the resource group itself."
  type        = string
}

variable "location" {
  description = "Azure region for every resource created by this module call."
  type        = string
}

variable "tags" {
  description = "Default tags applied to every resource created by this module call (e.g. the output of terraform-azure-tags). Overridden per-resource by that resource's own `tags` attribute, if set."
  type        = map(string)
  default     = {}
}

variable "enable_telemetry" {
  description = "Default AVM telemetry opt-in/out applied to every resource created by this module call. See https://aka.ms/avm/telemetry. Overridden per-resource by that resource's own `enable_telemetry` attribute, if set."
  type        = bool
  default     = true
}

variable "host_groups" {
  description = "Map of Dedicated Host groups to create, keyed by an arbitrary caller-chosen map key. Mirrors the inputs of Azure/avm-res-compute-hostgroup/azurerm v0.2.0 (https://registry.terraform.io/modules/Azure/avm-res-compute-hostgroup/azurerm/0.2.0) 1:1 -- see upstream docs for the schema of any field typed `any`. `name`, `tags` and `enable_telemetry` (where present upstream) are handled specially by this wrapper; every other field is passed straight through unmodified."
  type = map(object({
    tags                        = optional(map(string))
    enable_telemetry            = optional(bool)
    zone                        = optional(string, null)
    automatic_placement_enabled = optional(bool, null)
    dedicated_hosts             = optional(any, null)
    dedicated_host_group_name   = string
    platform_fault_domain_count = number
  }))
  default = {}
}
