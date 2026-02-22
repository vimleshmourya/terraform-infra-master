data "azurerm_client_config" "appregistrartion" {}

data "azuread_service_principal" "serviceprincipal" {
  display_name = "vkmourya260129-vkmourya26-791edf05-feb1-4fb6-b933-79da3db84248"
}

resource "azurerm_key_vault" "keyvault" {
  for_each                    = var.keyvaultmap
  name                        = each.value.keyvaultname
  location                    = each.value.location
  resource_group_name         = each.value.resource_group_name
  enabled_for_disk_encryption = true
  tenant_id                   = data.azurerm_client_config.appregistrartion.tenant_id
  soft_delete_retention_days  = 7
  purge_protection_enabled    = false
  sku_name                    = "standard"
}

resource "azurerm_key_vault_access_policy" "keyvaultaccesspolicy" {
  depends_on      = [azurerm_key_vault.keyvault]
  for_each        = var.keyvaultmap
  key_vault_id    = azurerm_key_vault.keyvault[each.key].id
  tenant_id       = data.azurerm_client_config.appregistrartion.tenant_id
  object_id       = data.azuread_service_principal.serviceprincipal.object_id
  key_permissions = ["Get", "List", "Update", "Create", "Import", "Delete", "Purge"]
  secret_permissions = ["Get", "Set", "List", "Delete", "Recover", "Backup", "Restore", "Purge" ]
}

resource "azurerm_key_vault_secret" "keyvaultsecret" {
  depends_on   = [azurerm_key_vault_access_policy.keyvaultaccesspolicy, azurerm_key_vault.keyvault]
  for_each     = var.keyvaultmap
  name         = each.value.keyvaultsecretname
  value        = each.value.keyvaultsecretvalue
  key_vault_id = azurerm_key_vault.keyvault[each.key].id
}
