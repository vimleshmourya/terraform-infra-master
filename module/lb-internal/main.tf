data "azurerm_subnet" "datasubnet" {
  for_each             = var.lbmap
  name                 = each.value.subnetname
  virtual_network_name = each.value.vnetname
  resource_group_name  = each.value.vnetrgname
}

resource "azurerm_lb" "internal-Lb" {
  for_each            = var.lbmap
  name                = each.value.lbname
  location            = each.value.location
  resource_group_name = each.value.lbrgname

  frontend_ip_configuration {
    name                          = each.value.frontendipname
    subnet_id                     = data.azurerm_subnet.datasubnet[each.key].id
    private_ip_address_allocation = "Dynamic"
  }
}

resource "azurerm_lb_backend_address_pool" "backendpool" {
  for_each        = var.lbmap
  loadbalancer_id = azurerm_lb.internal-Lb[each.key].id
  name            = each.value.backendpoolname
}

resource "azurerm_lb_rule" "lbrule" {
  for_each                       = var.lbmap
  loadbalancer_id                = azurerm_lb.internal-Lb[each.key].id
  name                           = each.value.lbrulename
  protocol                       = each.value.protocol
  frontend_port                  = each.value.frontendport
  backend_port                   = each.value.backendport
  frontend_ip_configuration_name = each.value.frontendipname
}

resource "azurerm_lb_probe" "lbprobe" {
  for_each        = var.lbmap
  loadbalancer_id = azurerm_lb.internal-Lb[each.key].id
  name            = each.value.probe_name
  port            = each.value.probe_port
}

