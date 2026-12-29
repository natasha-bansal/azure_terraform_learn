data "azurerm_network_interface" "nic1" {
  for_each = var.azvm1
  name = each.value.nicname
  resource_group_name = each.value.rg
}

resource "azurerm_linux_virtual_machine" "az_vm1" {
  for_each = var.azvm1
  name = each.value.vmname
  resource_group_name = each.value.rg
  location = each.value.location
  size = each.value.size
  admin_username = each.value.admin_username
  admin_password = each.value.admin_password
  network_interface_ids = [data.azurerm_network_interface.nic1[each.key].id]
  os_disk {
    caching              = "ReadWrite"
    storage_account_type = "Standard_LRS"
  }
  source_image_reference {
    publisher = each.value.publisher
    offer     = each.value.offer
    sku       = each.value.sku
    version   = each.value.version
  }
}