module "az_rg1" {
  source = "../../modules/rg"
  azrg1 = var.azrg1
}

module "az_sa1" {
  source = "../../modules/storageaccount"
  azsa1 = var.azsa1
  depends_on = [module.az_rg1]
}

module "az_vnet1" {
  source = "../../modules/vnet"
  azvnet1 = var.azvnet1
  depends_on = [module.az_rg1]
}

module "az_snet1" {
  source = "../../modules/subnet"
  snet1 = var.snet1
  depends_on = [module.az_rg1, module.az_vnet1]

}

module "az_nsg1" {
  source = "../../modules/nsg"
  nsg1 = var.aznsg1
  depends_on = [module.az_rg1, module.az_vnet1, module.az_snet1]
}

module "az_snet_nsg1" {
  source = "../../modules/ngssubnetmap"
  snet_nsg1 = var.snet_nsg1
  depends_on = [module.az_rg1, module.az_vnet1, module.az_snet1, module.az_nsg1]
}

module "az_nic1" {
  source = "../../modules/nic"
  nic1 = var.nic1
  depends_on = [module.az_rg1, module.az_vnet1, module.az_snet1, module.az_nsg1]
}

module "az_vm1" {
  source = "../../modules/vm"
  azvm1 = var.azvm1
  depends_on = [module.az_rg1, module.az_vnet1, module.az_snet1, module.az_nsg1, module.az_nic1]
}