# terraform-azure-network-vpngateway

Org-standard Terraform wrapper for: **local network gateways (on-prem peer definitions), virtual network gateway connections (VPN/ExpressRoute)**.

This repo bundles 2 related upstream AVM modules into one wrapper, since they're normally deployed together.

Deploys into an existing resource group (passed in via `resource_group_name` / `location`) -- this module does not create the resource group itself. Compose with [terraform-azure-naming](https://github.com/engryinker/terraform-azure-naming) for names and [terraform-azure-tags](https://github.com/engryinker/terraform-azure-tags) for the `tags` input.

## Usage

```hcl
module "network-vpngateway" {
  source = "git::https://github.com/engryinker/terraform-azure-network-vpngateway.git?ref=v1.0.0"

  resource_group_name = azurerm_resource_group.this.name
  location            = azurerm_resource_group.this.location
  tags                = module.tags.tags

  local_network_gateways = {
    example = {
      # see Inputs below -- every field upstream supports, see linked AVM module docs for the full schema
    }
  }

  virtual_network_gateway_connections = {
    example = {
      # see Inputs below -- every field upstream supports, see linked AVM module docs for the full schema
    }
  }
}
```

See [`examples/basic`](examples/basic) for a minimal runnable (zero-instance) example.

## Inputs

Beyond the standard `resource_group_name`, `location`, `tags`, `enable_telemetry` module-level variables, each map variable below mirrors its upstream AVM module's inputs 1:1 (fields typed `any` carry complex nested upstream schemas -- see the linked module docs):

### `local_network_gateways` (local network gateways (on-prem peer definitions))

Wraps [Azure/avm-res-network-localnetworkgateway/azurerm](https://registry.terraform.io/modules/Azure/avm-res-network-localnetworkgateway/azurerm/0.2.0) v0.2.0.

| Field | Type | Required | Notes |
| --- | --- | --- | --- |
| `name` | `string` | yes | Resource name. |
| `address_space` | `list(string)` | yes |  |
| `bgp_settings` | `any` | no |  |
| `customer_managed_key` | `any` | no |  |
| `managed_identities` | `any` | no |  |
| `role_assignments` | `any` | no |  |
| `gateway_address` | `string` | yes |  |
| `lock` | `any` | no |  |
| `tags` | `map(string)` | no | Overrides the module-level `tags` for this entry only. |
| `enable_telemetry` | `bool` | no | Overrides the module-level `enable_telemetry` for this entry only. |

### `virtual_network_gateway_connections` (virtual network gateway connections (VPN/ExpressRoute))

Wraps [Azure/avm-res-network-connection/azurerm](https://registry.terraform.io/modules/Azure/avm-res-network-connection/azurerm/0.2.1) v0.2.1.

| Field | Type | Required | Notes |
| --- | --- | --- | --- |
| `name` | `string` | yes | Resource name. |
| `connection_protocol` | `string` | no |  |
| `local_network_gateway_resource_id` | `string` | no |  |
| `routing_weight` | `number` | no |  |
| `use_policy_based_traffic_selectors` | `bool` | no |  |
| `connection_mode` | `string` | no |  |
| `ipsec_policy` | `any` | no |  |
| `shared_key` | `string` | no |  |
| `virtual_network_gateway_resource_id` | `string` | yes |  |
| `custom_bgp_addresses` | `any` | no |  |
| `dpd_timeout_seconds` | `string` | no |  |
| `egress_nat_rule_resource_ids` | `list(string)` | no |  |
| `enable_bgp` | `bool` | no |  |
| `lock` | `any` | no |  |
| `private_link_fast_path_enabled` | `bool` | no |  |
| `type` | `string` | yes |  |
| `authorization_key` | `string` | no |  |
| `express_route_circuit_resource_id` | `string` | no |  |
| `express_route_gateway_bypass` | `bool` | no |  |
| `ingress_nat_rule_resource_ids` | `list(string)` | no |  |
| `local_azure_ip_address_enabled` | `bool` | no |  |
| `traffic_selector_policy` | `any` | no |  |
| `tags` | `map(string)` | no | Overrides the module-level `tags` for this entry only. |
| `enable_telemetry` | `bool` | no | Overrides the module-level `enable_telemetry` for this entry only. |

## Outputs

- `local_network_gateways` -- map (same keys as the input) of every output from each created local network gateways (on-prem peer definitions).

- `virtual_network_gateway_connections` -- map (same keys as the input) of every output from each created virtual network gateway connections (VPN/ExpressRoute).
