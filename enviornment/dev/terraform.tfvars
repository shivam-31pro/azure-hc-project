child_rg = {
  rg1 = {
    name     = "ciro_rg26"
    location = "westus"
  }
}
c_vnet = {
  vnet1 = {
    name                = "ciro_vnet"
    location            = "westus"
    resource_group_name = "ciro_rg26"
    address_space       = ["10.0.0.0/16"]
  }
}
subnet = {
  sub1 = {
    name                 = "f_subnet"
    virtual_network_name = "ciro_vnet"
    resource_group_name  = "ciro_rg26"
    address_prefixes     = ["10.0.2.0/24"]
  }
  sub2 = {
    name                 = "b_subnet"
    virtual_network_name = "ciro_vnet"
    resource_group_name  = "ciro_rg26"
    address_prefixes     = ["10.0.3.0/24"]
  }
}
nicpip = {
  pip1 = {
    name                = "nic_pip1"
    resource_group_name = "ciro_rg26"
    location            = "westus"
    allocation_method   = "Static"
  }
  pip2 = {
    name                = "nic_pip2"
    resource_group_name = "ciro_rg26"
    location            = "westus"
    allocation_method   = "Static"
  }
}
vmsflix = {
  vm1 = {
    nic_name        = "nic_flix1"
    location        = "westus"
    rg_name         = "ciro_rg26"
    datasubnet_name = "f_subnet"
    nic_vnet_name   = "ciro_vnet"
    nic_pip_name    = "nic_pip1"
    vm_name         = "frontendvm"
    vm_location     = "westus"
    vm_size         = "Standard_D2s_v3"
    admin_username  = "shivam"
    admin_password  = "Shivamvm@26"
  }
  vm2 = {
    nic_name        = "nic_flix2"
    location        = "westus"
    rg_name         = "ciro_rg26"
    datasubnet_name = "b_subnet"
    nic_vnet_name   = "ciro_vnet"
    nic_pip_name    = "nic_pip1"
    vm_name         = "backendvm"
    vm_location     = "westus"
    vm_size         = "Standard_D2s_v3"
    admin_username  = "shivam"
    admin_password  = "Shivamvm@26"
  }
}


