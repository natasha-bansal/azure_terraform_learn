data "azurerm_subnet" "az_snet1" {
  for_each = var.snet_nsg1
  name = each.value.name
  virtual_network_name = each.value.vnet
  resource_group_name = each.value.rg
}

data "azurerm_network_security_group" "az_nsg1" {
  for_each = var.snet_nsg1
  name = each.value.nsg_name
  resource_group_name = each.value.rg
}
resource "azurerm_subnet_network_security_group_association" "az_snet_nsg1"{
    for_each = var.snet_nsg1
    subnet_id = data.azurerm_subnet.az_snet1[each.key].id
    network_security_group_id = data.azurerm_network_security_group.az_nsg1[each.key].id
}