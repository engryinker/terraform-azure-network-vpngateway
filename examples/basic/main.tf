terraform {
  required_version = ">= 1.7.0"
}

module "network-vpngateway" {
  source = "../.."

  resource_group_name = "rg-example"
  location            = "eastus"
  tags = {
    environment = "dev"
  }

  local_network_gateways              = {} # see README Inputs table / upstream module docs for the per-entry schema
  virtual_network_gateway_connections = {} # see README Inputs table / upstream module docs for the per-entry schema
}
