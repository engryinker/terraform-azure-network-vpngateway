# Org naming & tagging standard (Azure Naming & Tagging Standard runbook v1.0).
# Names: terraform-azure-naming, or with name_override = true each entry's
#        own name field, used as is.
# Tags:  terraform-azure-tags, merged over the entry's own tags.

module "tags" {
  source = "git::https://github.com/engryinker/terraform-azure-tags.git?ref=v2.0.0"

  env              = var.env
  owner            = var.owner
  cost_center      = var.cost_center
  workload         = var.workload
  managed_by       = var.managed_by
  recommended_tags = var.recommended_tags
  additional_tags  = var.additional_tags
}

module "naming_local_network_gateways" {
  source   = "git::https://github.com/engryinker/terraform-azure-naming.git?ref=v2.0.0"
  for_each = var.name_override ? {} : var.local_network_gateways

  workload       = coalesce(each.value.workload, var.workload)
  env            = var.env
  location       = var.location
  instance       = coalesce(each.value.instance, var.instance)
  resource_types = ["local_network_gateway"]
}

module "naming_virtual_network_gateway_connections" {
  source   = "git::https://github.com/engryinker/terraform-azure-naming.git?ref=v2.0.0"
  for_each = var.name_override ? {} : var.virtual_network_gateway_connections

  workload       = coalesce(each.value.workload, var.workload)
  env            = var.env
  location       = var.location
  instance       = coalesce(each.value.instance, var.instance)
  resource_types = ["vpn_connection"]
}

locals {
  local_network_gateways_names = {
    for k, v in var.local_network_gateways : k => var.name_override ? v.name : module.naming_local_network_gateways[k].names.local_network_gateway
  }
  local_network_gateways_tags = {
    for k, v in var.local_network_gateways : k => merge(v.tags == null ? {} : v.tags, module.tags.tags, { for w in compact([v.workload]) : "workload" => w })
  }
  virtual_network_gateway_connections_names = {
    for k, v in var.virtual_network_gateway_connections : k => var.name_override ? v.name : module.naming_virtual_network_gateway_connections[k].names.vpn_connection
  }
  virtual_network_gateway_connections_tags = {
    for k, v in var.virtual_network_gateway_connections : k => merge(v.tags == null ? {} : v.tags, module.tags.tags, { for w in compact([v.workload]) : "workload" => w })
  }
}

locals {
  # Entries that break the name_override contract: a name set while names are
  # generated, or a name missing while names are taken as given.
  name_override_errors = concat(
    [for k, v in var.local_network_gateways : "local_network_gateways[\"${k}\"].name" if(v.name != null) != var.name_override],
    [for k, v in var.virtual_network_gateway_connections : "virtual_network_gateway_connections[\"${k}\"].name" if(v.name != null) != var.name_override],
  )
}
