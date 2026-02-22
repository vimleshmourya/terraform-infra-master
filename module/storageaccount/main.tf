data "azurerm_subnet" "datasubnet" {
  for_each             = var.storageaccountmap
  name                 = each.value.subnetname
  virtual_network_name = each.value.vnetname
  resource_group_name  = each.value.resource_group_name
}

resource "azurerm_storage_account" "storageaccount" {
  for_each                 = var.storageaccountmap
  name                     = each.value.storageaccountname
  resource_group_name      = each.value.resource_group_name
  location                 = each.value.location
  account_tier             = each.value.account_tier
  account_replication_type = each.value.account_replication_type
}

resource "azurerm_private_endpoint" "privateendpoint" {
  for_each            = var.storageaccountmap
  name                = each.value.privateendpointname
  location            = each.value.location
  resource_group_name = each.value.resource_group_name
  subnet_id           = data.azurerm_subnet.datasubnet[each.key].id

  dynamic "private_service_connection" {
    for_each = each.value.private_service_connection
    content {
      name                           = private_service_connection.value.private_connection_resource_id_name
      private_connection_resource_id = azurerm_storage_account.storageaccount[each.key].id
      subresource_names              = private_service_connection.value.subresource_names
      is_manual_connection           = private_service_connection.value.is_manual_connection
    }
  }
}
