output "local_network_gateways" {
  description = "Map (same keys as var.local_network_gateways) of every output from each local network gateways (on-prem peer definitions) created -- see upstream module docs for the full shape."
  value       = module.local_network_gateway
}

output "virtual_network_gateway_connections" {
  description = "Map (same keys as var.virtual_network_gateway_connections) of every output from each virtual network gateway connections (VPN/ExpressRoute) created -- see upstream module docs for the full shape."
  value       = module.virtual_network_gateway_connection
}

output "names" {
  description = "Name of every resource created by this module call, per input map and key: the generated org-standard name, or with name_override = true the entry's own name."
  value = {
    local_network_gateways              = local.local_network_gateways_names
    virtual_network_gateway_connections = local.virtual_network_gateway_connections_names
  }

  precondition {
    condition     = length(distinct(values(local.local_network_gateways_names))) == length(local.local_network_gateways_names)
    error_message = "Several entries of var.local_network_gateways resolve to the same name. Give them distinct `instance` (or `workload`) values, or set name_override = true and name them yourself."
  }

  precondition {
    condition     = length(distinct(values(local.virtual_network_gateway_connections_names))) == length(local.virtual_network_gateway_connections_names)
    error_message = "Several entries of var.virtual_network_gateway_connections resolve to the same name. Give them distinct `instance` (or `workload`) values, or set name_override = true and name them yourself."
  }

  precondition {
    condition     = length(local.name_override_errors) == 0
    error_message = var.name_override ? "name_override = true takes every name as given, but these entries have none: ${join(", ", local.name_override_errors)}." : "name_override = false generates every name with terraform-azure-naming, but these entries set one: ${join(", ", local.name_override_errors)}. Remove it, or set name_override = true to use your own names."
  }
}
