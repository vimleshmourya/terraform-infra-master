rgmap = {
  rg1 = {
    name     = "rg-vnet-001"
    location = "westeurope"
  }
  rg2 = {
    name     = "rg-vm-001"
    location = "westeurope"
  }
}


vnetmap = {
  vnet1 = {
    name                = "vm-vnet-001"
    location            = "westeurope"
    resource_group_name = "rg-vnet-001"
    address_space       = ["10.0.0.0/16"]
  }
}

subnetmap = {
  subnet1 = {
    subnetname          = "vm-subnet-001"
    resource_group_name = "rg-vnet-001"
    vnetname            = "vm-vnet-001"
    address_prefixes    = ["10.0.1.0/24"]
  }
  subnet2 = {
    subnetname          = "vm-subnet-002"
    resource_group_name = "rg-vnet-001"
    vnetname            = "vm-vnet-001"
    address_prefixes    = ["10.0.2.0/24"]
  }
  subnet3 = {
    subnetname          = "AzureBastionSubnet"
    resource_group_name = "rg-vnet-001"
    vnetname            = "vm-vnet-001"
    address_prefixes    = ["10.0.3.0/24"]
  }
}


publicipmap = {
  publicip1 = {
    publicipname        = "vm-publicip-001"
    resource_group_name = "rg-vnet-001"
    location            = "westeurope"
  }
  publicip2 = {
    publicipname        = "appgw-publicip-001"
    resource_group_name = "rg-vnet-001"
    location            = "westeurope"
  }
}

storageaccountmap = {
  storageaccount1 = {
    storageaccountname       = "vmstorageaccount001"
    resource_group_name      = "rg-vm-001"
    location                 = "westeurope"
    account_tier             = "Standard"
    account_replication_type = "GRS"
    privateendpointname      = "vmstorageaccount001-pe"
    subnetname               = "vm-subnet-001"
    vnetname                 = "vm-vnet-001"
    private_service_connection = [
      {
        private_connection_resource_id_name = "storageaccountpe-connection"
        subresource_names                   = ["blob"]
        is_manual_connection                = false
      }
    ]
  }
}

vmmap = {
  vm1 = {
    vmname              = "vm-001"
    keyvaultname        = "mykeyvault56"
    keyvaultsecretname  = "vmsecret01"
    resource_group_name = "rg-vm-001"
    vnetrgname          = "rg-vnet-001"
    location            = "westeurope"
    size                = "Standard_F1ads_v7"
    subnetname          = "vm-subnet-001"
    vnetname            = "vm-vnet-001"
    nicname             = "vm-nic-001"
    ip_configurations = [
      {
        name                          = "ipconfig1"
        private_ip_address_allocation = "Dynamic"
      }
    ]
    image_reference = [
      {
        publisher = "Canonical"
        offer     = "0001-com-ubuntu-server-jammy"
        sku       = "22_04-lts-gen2"
        version   = "latest"
      }
    ]
  }
  vm2 = {
    vmname              = "vm-002"
    keyvaultname        = "mykeyvault56"
    keyvaultsecretname  = "vmsecret01"
    resource_group_name = "rg-vm-001"
    vnetrgname          = "rg-vnet-001"
    location            = "westeurope"
    size                = "Standard_F1ads_v7"
    subnetname          = "vm-subnet-002"
    vnetname            = "vm-vnet-001"
    nicname             = "vm-nic-002"
    ip_configurations = [
      {
        name                          = "ipconfig1"
        private_ip_address_allocation = "Dynamic"
      }
    ]
    image_reference = [
      {
        publisher = "Canonical"
        offer     = "0001-com-ubuntu-server-jammy"
        sku       = "22_04-lts-gen2"
        version   = "latest"
      }
    ]
  }
}

keyvaultmap = {
  keyvault1 = {
    keyvaultname        = "mykeyvault56"
    resource_group_name = "rg-vm-001"
    location            = "westeurope"
    keyvaultsecretname  = "vmsecret01"
    keyvaultsecretvalue = "vimlesh@1234"
  }
}

bastionmap = {
  bastion1 = {
    bastionname         = "bastionhost001"
    subnetname          = "AzureBastionSubnet"
    vnetname            = "vm-vnet-001"
    resource_group_name = "rg-vnet-001"
    location            = "westeurope"
    publicipname        = "vm-publicip-001"
    ip_configurations = [
      {
        name = "configuration"
      }
    ]
  }
}

loganalyticsworkspacemap = {
  loganalyticsworkspace1 = {
    name                = "loganalyticsworkspace001"
    location            = "westeurope"
    resource_group_name = "rg-vm-001"
  }
}

nsgmap = {
  nsgsubnet1 = {
    nsgname             = "vm-subnet-001-nsg"
    location            = "westeurope"
    resource_group_name = "rg-vnet-001"
  }
  nsgsubnet2 = {
    nsgname             = "vm-subnet-002-nsg"
    location            = "westeurope"
    resource_group_name = "rg-vnet-001"
  }
}

nsgrulesmap = {
  nsg1rule1 = {
    nsgname                    = "vm-subnet-001-nsg"
    resource_group_name        = "rg-vnet-001"
    security_rule_name         = "allow_ssh"
    priority                   = 100
    direction                  = "Inbound"
    access                     = "Allow"
    protocol                   = "Tcp"
    source_port_range          = "*"
    destination_port_range     = "22"
    source_address_prefix      = "*"
    destination_address_prefix = "*"
  }
  nsg2rule1 = {
    nsgname                    = "vm-subnet-002-nsg"
    resource_group_name        = "rg-vnet-001"
    security_rule_name         = "allow_ssh"
    priority                   = 100
    direction                  = "Inbound"
    access                     = "Allow"
    protocol                   = "Tcp"
    source_port_range          = "*"
    destination_port_range     = "22"
    source_address_prefix      = "*"
    destination_address_prefix = "*"
  }
}

subnetnsgassociation = {
  associationsubnet1 = {
    subnetname          = "vm-subnet-001"
    vnetname            = "vm-vnet-001"
    resource_group_name = "rg-vnet-001"
    nsgname             = "vm-subnet-001-nsg"
  }
  associationsubnet2 = {
    subnetname          = "vm-subnet-002"
    vnetname            = "vm-vnet-001"
    resource_group_name = "rg-vnet-001"
    nsgname             = "vm-subnet-002-nsg"
  }
}

lbmap = {
  lb1 = {
    lbname          = "internal-lb-001"
    location        = "westeurope"
    lbrgname        = "rg-vnet-001"
    subnetname      = "vm-subnet-001"
    vnetrgname      = "rg-vnet-001"
    vnetname        = "vm-vnet-001"
    frontendipname  = "frontendipconfig1"
    backendpoolname = "backendpool1"
    lbrulename      = "lbrule1"
    protocol        = "Tcp"
    frontendport    = 80
    backendport     = 80
    probe_name      = "lbprobe1"
    probe_port      = 80
  }
}

lbbackendpoolassociation = {
  association1 = {
    nicname         = "vm-nic-001"
    nicrgname       = "rg-vm-001"
    lbname          = "internal-lb-001"
    lbrgname        = "rg-vnet-001"
    backendpoolname = "backendpool1"
    nicipconfigname = "ipconfig1"
  }
  association2 = {
    nicname         = "vm-nic-002"
    nicrgname       = "rg-vm-001"
    lbname          = "internal-lb-001"
    lbrgname        = "rg-vnet-001"
    backendpoolname = "backendpool1"
    nicipconfigname = "ipconfig1"
  }
}

appgwmap = {
  appgw1 = {
    appgwname    = "appgw-001"
    subnetname   = "vm-subnet-001"
    vnetname     = "vm-vnet-001"
    vnetrgname   = "rg-vnet-001"
    publicipname = "appgw-publicip-001"
    appgwrgname  = "rg-vnet-001"
    location     = "westeurope"
    request_routing_rules = [
      {
        name                       = "rule1"
        priority                   = 100
        rule_type                  = "Basic"
        http_listener_name         = "appgw-listener1"
        backend_address_pool_name  = "appgw-backendpool1"
        backend_http_settings_name = "appgw-httpsettings1"
      }
    ]
    skusize = [
      {
        name     = "Standard_v2"
        tier     = "Standard_v2"
        capacity = 2
      }
    ]
    gateway_ip_configurations = [
      {
        name = "appgw-ipconfig1"
      }
    ]
    frontend_ports = [
      {
        name = "appgw-frontendport1"
        port = 80
      }
    ]
    frontend_ip_configurations = [
      {
        name = "appgw-frontendipconfig1"

      }
    ]
    backend_address_pools = [
      {
        name = "appgw-backendpool1"
      }
    ]
    backend_http_settings = [
      {
        name                  = "appgw-httpsettings1"
        cookie_based_affinity = "Disabled"
        path                  = "/path1/"
        port                  = 80
        protocol              = "Http"
      }
    ]
    http_listeners = [
      {
        name                           = "appgw-listener1"
        frontend_ip_configuration_name = "appgw-frontendipconfig1"
        frontend_port_name             = "appgw-frontendport1"
        protocol                       = "Http"
      }
    ]
  }
}

trafficmanagermap = {
  trafficmanager1 = {
    trafficmanagername     = "trafficmanager001"
    trafficmanagerrg       = "rg-vnet-001"
    trafficroutingmethod   = "Weighted"
    weight                 = 100
    targetresourceid       = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/rg-vm-001/providers/Microsoft.Network/publicIPAddresses/vm-publicip-001"
  }
}