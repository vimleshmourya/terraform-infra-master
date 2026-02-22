# locals {
#   tags = {
#     service_name = "SAP on Azure"
#     owner        = "SAP-team"
#     environment  = "production"
#   }
# }

resource "azurerm_resource_group" "rg" {
  for_each = var.rgmap
  name     = each.value.name
  location = each.value.location
  # tags     = local.tags
}


