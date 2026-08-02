variable "c_vnet" {}
resource "azurerm_virtual_network" "c_vnet"{
    for_each=var.c_vnet
    name=each.value.name
    location=each.value.location
    resource_group_name=each.value.resource_group_name
    address_space=each.value.address_space
}