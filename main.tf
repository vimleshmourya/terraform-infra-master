module "rg" {
  source = "./module/rg"
  rgmap = var.rgmap
}

module "vnet" {
  depends_on = [ module.rg ]
  source = "./module/vnet"
  vnetmap = var.vnetmap
}

module "nsg" {
  depends_on = [ module.rg ]
  source = "./module/nsg"
  nsgmap = var.nsgmap
}

module "nsgrules" {
  depends_on = [ module.rg, module.nsg ]
  source = "./module/nsgrules"
  nsgrulesmap = var.nsgrulesmap
}

module "subnet" {
  depends_on = [ module.rg, module.vnet ]
  source = "./module/subnet"
  subnetmap = var.subnetmap
}

module "subnetnsgassociation" {
  depends_on = [ module.rg, module.nsg, module.subnet ]
  source = "./module/subnetnsgassociate"
  subnetnsgassociation = var.subnetnsgassociation
}

module "publicip" {
  depends_on = [ module.rg, module.subnet ]
  source = "./module/publicip"
  publicipmap = var.publicipmap
}

module "keyvault" {
  depends_on = [ module.rg ]
  source = "./module/keyvault"
  keyvaultmap = var.keyvaultmap
}

module "vm" {
  depends_on = [ module.rg, module.subnet, module.keyvault ]
  source = "./module/vm"
  vmmap = var.vmmap
}

module "bastion" {
  depends_on = [ module.rg, module.subnet, module.publicip ]
  source = "./module/bastion"
  bastionmap = var.bastionmap
}

module "loganalyticsworkspace" {
  depends_on = [ module.rg ]
  source = "./module/loganalytics"
  loganalyticsworkspacemap = var.loganalyticsworkspacemap
}

module "lb-internal" {
  depends_on = [ module.rg, module.subnet ]
  source = "./module/lb-internal"
  lbmap = var.lbmap
}

module "lbbackendpoolassociation" {
  depends_on = [ module.rg, module.subnet, module.lb-internal, module.vm ]
  source = "./module/lbbackendpoolassociation"
  lbbackendpoolassociation = var.lbbackendpoolassociation
}

module "appgw" {
  depends_on = [ module.rg, module.subnet, module.publicip ]
  source = "./module/appgw"
  appgwmap = var.appgwmap
}