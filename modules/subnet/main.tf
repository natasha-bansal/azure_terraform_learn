resource "azurerm_subnet" "az_snet1"{
    for_each = var.snet1
    name = each.value.name
    resource_group_name = each.value.rg
    virtual_network_name = each.value.vnet
    address_prefixes = each.value.address_prefixes
}