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

variable "local_network_gateways" {
  description = "Map of local network gateways (on-prem peer definitions) to create, keyed by an arbitrary caller-chosen map key. Mirrors the inputs of Azure/avm-res-network-localnetworkgateway/azurerm v0.2.0 (https://registry.terraform.io/modules/Azure/avm-res-network-localnetworkgateway/azurerm/0.2.0) 1:1 -- see upstream docs for the schema of any field typed `any`. `name`, `tags` and `enable_telemetry` (where present upstream) are handled specially by this wrapper; every other field is passed straight through unmodified."
  type = map(object({
    name                 = string
    tags                 = optional(map(string))
    enable_telemetry     = optional(bool)
    address_space        = list(string)
    bgp_settings         = optional(any, null)
    customer_managed_key = optional(any, null)
    managed_identities   = optional(any, null)
    role_assignments     = optional(any, null)
    gateway_address      = string
    lock                 = optional(any, null)
  }))
  default = {}
}

variable "virtual_network_gateway_connections" {
  description = "Map of virtual network gateway connections (VPN/ExpressRoute) to create, keyed by an arbitrary caller-chosen map key. Mirrors the inputs of Azure/avm-res-network-connection/azurerm v0.2.1 (https://registry.terraform.io/modules/Azure/avm-res-network-connection/azurerm/0.2.1) 1:1 -- see upstream docs for the schema of any field typed `any`. `name`, `tags` and `enable_telemetry` (where present upstream) are handled specially by this wrapper; every other field is passed straight through unmodified."
  type = map(object({
    name                                = string
    tags                                = optional(map(string))
    enable_telemetry                    = optional(bool)
    connection_protocol                 = optional(string, "IKEv2")
    local_network_gateway_resource_id   = optional(string, null)
    routing_weight                      = optional(number, null)
    use_policy_based_traffic_selectors  = optional(bool, null)
    connection_mode                     = optional(string, "Default")
    ipsec_policy                        = optional(any, null)
    shared_key                          = optional(string, null)
    virtual_network_gateway_resource_id = string
    custom_bgp_addresses                = optional(any, null)
    dpd_timeout_seconds                 = optional(string, null)
    egress_nat_rule_resource_ids        = optional(list(string), null)
    enable_bgp                          = optional(bool, false)
    lock                                = optional(any, null)
    private_link_fast_path_enabled      = optional(bool, false)
    type                                = string
    authorization_key                   = optional(string, null)
    express_route_circuit_resource_id   = optional(string, null)
    express_route_gateway_bypass        = optional(bool, null)
    ingress_nat_rule_resource_ids       = optional(list(string), null)
    local_azure_ip_address_enabled      = optional(bool, null)
    traffic_selector_policy             = optional(any, null)
  }))
  default = {}
}
