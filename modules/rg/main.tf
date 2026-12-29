resource "azurerm_resource_group" "az_rg1" {
    for_each = var.azrg1

    name = each.value.name
    location = each.value.location
  
}