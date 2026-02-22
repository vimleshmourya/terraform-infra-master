data "azurerm_subnet" "datasubnet" {
  for_each             = var.subnetnsgassociation
  name                 = each.value.subnetname
  virtual_network_name = each.value.vnetname
  resource_group_name  = each.value.resource_group_name
}

data "azurerm_network_security_group" "datansg" {
  for_each            = var.subnetnsgassociation
  name                = each.value.nsgname
  resource_group_name = each.value.resource_group_name
}

resource "azurerm_subnet_network_security_group_association" "subnetnsgassociation" {
  for_each                  = var.subnetnsgassociation
  subnet_id                 = data.azurerm_subnet.datasubnet[each.key].id
  network_security_group_id = data.azurerm_network_security_group.datansg[each.key].id
}
