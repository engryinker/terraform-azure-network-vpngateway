data "azurerm_resource_group" "this" {
  name = var.resource_group_name
}

module "local_network_gateway" {
  source   = "Azure/avm-res-network-localnetworkgateway/azurerm"
  version  = "0.2.0"
  for_each = var.local_network_gateways

  name                 = local.local_network_gateways_names[each.key]
  location             = var.location
  resource_group_name  = var.resource_group_name
  tags                 = local.local_network_gateways_tags[each.key]
  enable_telemetry     = coalesce(each.value.enable_telemetry, var.enable_telemetry)
  address_space        = each.value.address_space
  bgp_settings         = each.value.bgp_settings
  customer_managed_key = each.value.customer_managed_key
  managed_identities   = each.value.managed_identities
  role_assignments     = each.value.role_assignments
  gateway_address      = each.value.gateway_address
  lock                 = each.value.lock
}

module "virtual_network_gateway_connection" {
  source   = "Azure/avm-res-network-connection/azurerm"
  version  = "0.2.1"
  for_each = var.virtual_network_gateway_connections

  name                                = local.virtual_network_gateway_connections_names[each.key]
  location                            = var.location
  resource_group_name                 = var.resource_group_name
  tags                                = local.virtual_network_gateway_connections_tags[each.key]
  enable_telemetry                    = coalesce(each.value.enable_telemetry, var.enable_telemetry)
  connection_protocol                 = each.value.connection_protocol
  local_network_gateway_resource_id   = each.value.local_network_gateway_resource_id
  routing_weight                      = each.value.routing_weight
  use_policy_based_traffic_selectors  = each.value.use_policy_based_traffic_selectors
  connection_mode                     = each.value.connection_mode
  ipsec_policy                        = each.value.ipsec_policy
  shared_key                          = each.value.shared_key
  virtual_network_gateway_resource_id = each.value.virtual_network_gateway_resource_id
  custom_bgp_addresses                = each.value.custom_bgp_addresses
  dpd_timeout_seconds                 = each.value.dpd_timeout_seconds
  egress_nat_rule_resource_ids        = each.value.egress_nat_rule_resource_ids
  enable_bgp                          = each.value.enable_bgp
  lock                                = each.value.lock
  private_link_fast_path_enabled      = each.value.private_link_fast_path_enabled
  type                                = each.value.type
  authorization_key                   = each.value.authorization_key
  express_route_circuit_resource_id   = each.value.express_route_circuit_resource_id
  express_route_gateway_bypass        = each.value.express_route_gateway_bypass
  ingress_nat_rule_resource_ids       = each.value.ingress_nat_rule_resource_ids
  local_azure_ip_address_enabled      = each.value.local_azure_ip_address_enabled
  traffic_selector_policy             = each.value.traffic_selector_policy
}
