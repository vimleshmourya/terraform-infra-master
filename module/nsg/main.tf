resource "azurerm_network_security_group" "nsg" {
  for_each            = var.nsgmap
  name                = each.value.nsgname
  location            = each.value.location
  resource_group_name = each.value.resource_group_name
}