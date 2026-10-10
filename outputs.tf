output "host_groups" {
  description = "Map (same keys as var.host_groups) of every output from each Dedicated Host groups created -- see upstream module docs for the full shape."
  value       = module.host_group
}
