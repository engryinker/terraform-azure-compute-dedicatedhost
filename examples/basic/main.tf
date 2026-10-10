terraform {
  required_version = ">= 1.7.0"
}

module "compute-dedicatedhost" {
  source = "../.."

  resource_group_name = "rg-example"
  location            = "eastus"
  tags = {
    environment = "dev"
  }

  host_groups = {} # see README Inputs table / upstream module docs for the per-entry schema
}
