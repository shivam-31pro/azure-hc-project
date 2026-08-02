data "azurerm_subnet" "data_subnet" {
  for_each             = var.vmsflix
  name                 = each.value.datasubnet_name
  virtual_network_name = each.value.nic_vnet_name
  resource_group_name  = each.value.rg_name
}

data "azurerm_public_ip" "data_publicip" {
  for_each            = var.vmsflix
  name                = each.value.nic_pip_name
  resource_group_name = each.value.rg_name
}
