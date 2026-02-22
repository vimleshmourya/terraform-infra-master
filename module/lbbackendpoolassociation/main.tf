data "azurerm_network_interface" "datanic" {
  for_each            = var.lbbackendpoolassociation
  name                = each.value.nicname
  resource_group_name = each.value.nicrgname
}

data "azurerm_lb" "datalb" {
  for_each            = var.lbbackendpoolassociation
  name                = each.value.lbname
  resource_group_name = each.value.lbrgname
}

data "azurerm_lb_backend_address_pool" "datalbbackendpool" {
  for_each        = var.lbbackendpoolassociation
  name            = each.value.backendpoolname
  loadbalancer_id = data.azurerm_lb.datalb[each.key].id
}

resource "azurerm_network_interface_backend_address_pool_association" "backendpoolassociation" {
  for_each                = var.lbbackendpoolassociation
  network_interface_id    = data.azurerm_network_interface.datanic[each.key].id
  ip_configuration_name   = each.value.nicipconfigname
  backend_address_pool_id = data.azurerm_lb_backend_address_pool.datalbbackendpool[each.key].id
}
