data "azurerm_subnet" "subnet1" {
    for_each = var.nic1
    name                 = each.value.subnet_name
    virtual_network_name = each.value.vnet_name
    resource_group_name  = each.value.rg
}

resource "azurerm_network_interface" "az_nic1"{
    for_each = var.nic1
    name = each.value.nicname
    resource_group_name = each.value.rg
    location = each.value.location
    ip_configuration {
        name                          = each.value.ipconfig_name
        subnet_id                     = data.azurerm_subnet.subnet1[each.key].id
        private_ip_address_allocation = each.value.private_ip_address_allocation
    }
}