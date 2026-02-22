locals {
  tag1 = {
    service_name = "SAP on Azure"
    owner        = "SAP-team"
    environment  = "production"
  }  
  tag2 = {
    cost-center  = "32654"
  }

}

resource "azurerm_virtual_network" "vnet" {
    for_each = var.vnetmap
  name                = each.value.name
  location            = each.value.location
  resource_group_name = each.value.resource_group_name
  address_space       = each.value.address_space
  tags = merge(local.tag1, local.tag2)
}