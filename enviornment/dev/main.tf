module "resource_group" {
    source   = "../../child_modules/azurerm_resource_group"
  child_rg = var.child_rg
}
module "virtual_network" {
  depends_on = [ module.resource_group ]
  source = "../../child_modules/azurerm_vnet"
  c_vnet = var.c_vnet
}

module "azurerm_subnet" {
  depends_on = [ module.virtual_network ]
  source = "../../child_modules/azurerm_subnet"
  subnet = var.subnet

}

module "azurerm_public_ip" {
  depends_on = [ module.resource_group ]
  source = "../../child_modules/azurerm_public_ip"
  nicpip = var.nicpip
}
module "virtual_machine" {
  depends_on = [ module.azurerm_public_ip, module.azurerm_subnet]
  source  = "../../child_modules/azurerm_vm"
  vmsflix = var.vmsflix
}
