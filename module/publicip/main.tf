resource "azurerm_public_ip" "publicip" {
    for_each = var.publicipmap
  name                = each.value.publicipname
  resource_group_name = each.value.resource_group_name
  location            = each.value.location
  allocation_method   = "Static"
}