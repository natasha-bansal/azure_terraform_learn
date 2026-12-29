
resource "azurerm_virtual_network" "az_vnet1"{
    for_each = var.azvnet1
    name = each.value.name
    resource_group_name = each.value.rg
    location = each.value.location
    address_space = each.value.address_space
}