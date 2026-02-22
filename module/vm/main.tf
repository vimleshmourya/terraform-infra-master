data "azurerm_subnet" "datasubnet" {
  for_each             = var.vmmap
  name                 = each.value.subnetname
  virtual_network_name = each.value.vnetname
  resource_group_name  = each.value.vnetrgname
}

data "azurerm_key_vault" "datakeyvault" {
    for_each            = var.vmmap
  name                = each.value.keyvaultname
  resource_group_name = each.value.resource_group_name
}

data "azurerm_key_vault_secret" "datakeyvaultsecret" {
    for_each = var.vmmap
  name         = each.value.keyvaultsecretname
  key_vault_id = data.azurerm_key_vault.datakeyvault[each.key].id
}

resource "azurerm_network_interface" "nic" {
    for_each = var.vmmap
  name                = each.value.nicname
  location            = each.value.location
  resource_group_name = each.value.resource_group_name

  dynamic "ip_configuration" {
    for_each = each.value.ip_configurations
    content {
      name                          = ip_configuration.value.name
      subnet_id                     = data.azurerm_subnet.datasubnet[each.key].id
      private_ip_address_allocation = ip_configuration.value.private_ip_address_allocation
    }
  }
}

resource "azurerm_linux_virtual_machine" "vm" {
    for_each = var.vmmap
  name                = each.value.vmname
  resource_group_name = each.value.resource_group_name
  location            = each.value.location
  size                = each.value.size
  admin_username      = "adminuser"
  admin_password = data.azurerm_key_vault_secret.datakeyvaultsecret[each.key].value
  disable_password_authentication = false
  network_interface_ids = [ azurerm_network_interface.nic[each.key].id, ]

  os_disk {
    caching              = "ReadWrite"
    storage_account_type = "Standard_LRS"
  }

  dynamic "source_image_reference" {
    for_each = each.value.image_reference
    content {
      publisher = source_image_reference.value.publisher
      offer     = source_image_reference.value.offer
      sku       = source_image_reference.value.sku
      version   = source_image_reference.value.version
    }
  }
}