azrg1 = {
    azrg1 = { 
        name = "rg1_dev"
        location = "eastus"
    }
}

azsa1 = {
    azsa1 = {
        name = "sa1dev23434543"
        location = "eastus"
        rg = "rg1"
        account_replication_type = "LRS"
        account_tier = "Standard"
    }
}

azvnet1 = {
    azvnet1 = {
        name = "vnet1_dev"
        location = "eastus"
        rg = "rg1"
        address_space = ["10.0.0.0/16"]
    }
}

snet1 = {
    snet1 = {
        name = "snet1_dev"
        location = "eastus"
        rg = "rg1"
        vnet = "vnet1"
        address_prefixes = ["10.0.1.0/24"]
    }
}


aznsg1 = {
    aznsg1 = {
  name = "nsg1_dev"
  location = "eastus"
  rg = "rg1"
  rule_name = "rule1"
  priority = 1000
  direction = "Inbound"
  access = "Allow"
  protocol = "Tcp"
    }
}

snet_nsg1 = {
    snet_nsg1 = {
        name = "snet1_dev"
        vnet = "vnet1_dev"
        rg = "rg1_dev"
        nsg_name = "nsg1_dev"
    }
}

nic1 = {
    nic1 = {
        subnet_name = "snet1_dev"
        vnet_name = "vnet1_dev"
        rg = "rg1_dev"
        nicname = "nic1_dev"
        location = "eastus"
        ipconfig_name = "ipconfig1_dev"
        private_ip_address_allocation = "Dynamic"
    }
}



azvm1 = {
    azvm1 = {
        nicname = "nic1_dev"
        rg = "rg1_dev"
        location = "eastus"
        vmname = "vm1_dev"
        size = "Standard_B2ats_v2"
        admin_username = "devops"
        admin_password = "insiders@123"
        publisher = "Canonical"
        offer = "0001-com-ubuntu-server-jammy"
        sku = "22_04-lts-gen2"
        version = "latest"
    }
}