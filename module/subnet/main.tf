data "azurerm_virtual_network" "datavnet" {
  for_each            = var.subnetmap
  name                = each.value.vnetname
  resource_group_name = each.value.resource_group_name
}


resource "azurerm_subnet" "subnet" {
  for_each             = var.subnetmap
  name                 = each.value.subnetname
  resource_group_name  = each.value.resource_group_name
  virtual_network_name = each.value.vnetname
  address_prefixes     = each.value.address_prefixes
}