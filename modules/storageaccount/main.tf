resource "azurerm_storage_account" "az_sa1"{
    for_each = var.azsa1
    name = each.value.name
    resource_group_name = each.value.rg
    location = each.value.location
    account_tier = each.value.account_tier
    account_replication_type = each.value.account_replication_type
}