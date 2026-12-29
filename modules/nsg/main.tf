resource "azurerm_network_security_group" "az_nsg1"{
    for_each = var.nsg1
    name = each.value.name
    resource_group_name = each.value.rg
    location = each.value.location

  security_rule {
    name                       = each.value.rule_name
    priority                   = each.value.priority
    direction                  = each.value.direction
    access                     = each.value.access
    protocol                   = each.value.protocol
    source_port_range          = "*"
    destination_port_range     = "*"
    source_address_prefix      = "*"
    destination_address_prefix = "*"
  }
}