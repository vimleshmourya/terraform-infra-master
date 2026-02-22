
resource "azurerm_traffic_manager_profile" "trafficmanager" {
    for_each = var.trafficmanagermap
  name                   = each.value.trafficmanagername
  resource_group_name    = each.value.trafficmanagerrg
  traffic_routing_method = each.value.trafficroutingmethod

  dns_config {
    relative_name = "${each.value.trafficmanagername}.trafficmanager.net"
    ttl           = 100
  }

  monitor_config {
    protocol                     = "HTTP"
    port                         = 80
    path                         = "/"
    interval_in_seconds          = 30
    timeout_in_seconds           = 9
    tolerated_number_of_failures = 3
  }
}

resource "azurerm_traffic_manager_azure_endpoint" "trafficmanagerendpoint" {
    for_each = var.trafficmanagermap
  name                 = "${each.value.trafficmanagername}-endpoint"
  profile_id           = azurerm_traffic_manager_profile.trafficmanager[each.key].id
  weight               = each.value.weight
  target_resource_id   = each.value.targetresourceid
}