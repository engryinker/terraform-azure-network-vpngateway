output "local_network_gateways" {
  description = "Map (same keys as var.local_network_gateways) of every output from each local network gateways (on-prem peer definitions) created -- see upstream module docs for the full shape."
  value       = module.local_network_gateway
}

output "virtual_network_gateway_connections" {
  description = "Map (same keys as var.virtual_network_gateway_connections) of every output from each virtual network gateway connections (VPN/ExpressRoute) created -- see upstream module docs for the full shape."
  value       = module.virtual_network_gateway_connection
}
