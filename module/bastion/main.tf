data "azurerm_public_ip" "datapublicip" {
    for_each = var.bastionmap
  name                = each.value.publicipname
  resource_group_name = each.value.resource_group_name
}

data "azurerm_subnet" "datasubnet" {
  for_each             = var.bastionmap
  name                 = each.value.subnetname
  virtual_network_name = each.value.vnetname
  resource_group_name  = each.value.resource_group_name
}

resource "azurerm_bastion_host" "bastion" {
    for_each = var.bastionmap
  name                = each.value.bastionname
  location            = each.value.location
  resource_group_name = each.value.resource_group_name

  dynamic "ip_configuration" {
    for_each = each.value.ip_configurations
    content {
      name                 = ip_configuration.value.name
      subnet_id            = data.azurerm_subnet.datasubnet[each.key].id
      public_ip_address_id = data.azurerm_public_ip.datapublicip[each.key].id
    }
  }
}