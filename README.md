# terraform-azure-compute-dedicatedhost

Org-standard Terraform wrapper for: **Dedicated Host groups**.

Deploys into an existing resource group (passed in via `resource_group_name` / `location`) -- this module does not create the resource group itself. Compose with [terraform-azure-naming](https://github.com/engryinker/terraform-azure-naming) for names and [terraform-azure-tags](https://github.com/engryinker/terraform-azure-tags) for the `tags` input.

## Usage

```hcl
module "compute-dedicatedhost" {
  source = "git::https://github.com/engryinker/terraform-azure-compute-dedicatedhost.git?ref=v1.0.0"

  resource_group_name = azurerm_resource_group.this.name
  location            = azurerm_resource_group.this.location
  tags                = module.tags.tags

  host_groups = {
    example = {
      # see Inputs below -- every field upstream supports, see linked AVM module docs for the full schema
    }
  }
}
```

See [`examples/basic`](examples/basic) for a minimal runnable (zero-instance) example.

## Inputs

Beyond the standard `resource_group_name`, `location`, `tags`, `enable_telemetry` module-level variables, each map variable below mirrors its upstream AVM module's inputs 1:1 (fields typed `any` carry complex nested upstream schemas -- see the linked module docs):

### `host_groups` (Dedicated Host groups)

Wraps [Azure/avm-res-compute-hostgroup/azurerm](https://registry.terraform.io/modules/Azure/avm-res-compute-hostgroup/azurerm/0.2.0) v0.2.0.

| Field | Type | Required | Notes |
| --- | --- | --- | --- |
| `zone` | `string` | no |  |
| `automatic_placement_enabled` | `bool` | no |  |
| `dedicated_hosts` | `any` | no |  |
| `dedicated_host_group_name` | `string` | yes |  |
| `platform_fault_domain_count` | `number` | yes |  |
| `tags` | `map(string)` | no | Overrides the module-level `tags` for this entry only. |
| `enable_telemetry` | `bool` | no | Overrides the module-level `enable_telemetry` for this entry only. |

## Outputs

- `host_groups` -- map (same keys as the input) of every output from each created Dedicated Host groups.
