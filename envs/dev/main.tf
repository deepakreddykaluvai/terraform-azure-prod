module "networking" {
  source = "../../modules/networking"
  resource_group_name = "rg-${var.environment}"
  location = var.location
  vnet_name = "vnet-${var.environment}"
  vnet_address_space = ["10.0.0.0/16"]
  subnet_name = "subnet-${var.environment}"
  subnet_address_prefixes = ["10.0.1.0/26"]
}

module "compute" {
  source = "../../modules/compute"
  vm_name = "vm-${var.environment}"
  location = var.location
  resource_group_name = module.networking.resource_group_name
  subnet_id = module.networking.subnet_id
  admin_username = var.admin_username
  ssh_public_key = file("~/.ssh/id_ed25519.pub")
}

module "storage" {
  source = "../../modules/storage"
  location = var.location
  resource_group_name = module.networking.resource_group_name
  storage_account_name = "st${var.environment}demo${var.location}123"
}

resource "azurerm_role_assignment" "vm_storage_access" {
  scope = module.storage.storage_account_id
  role_definition_name = "Storage Blob Data Contributor"
  principal_id = module.compute.principal_id
}