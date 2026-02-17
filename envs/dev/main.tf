module "networking-1" {
  source = "../../modules/networking"
  resource_group_name = "rg-${var.environment}"
  location = var.location
  vnet_name = "vnet-${var.environment}-1"
  vnet_address_space = ["10.0.0.0/16"]
  subnet_name = "subnet-${var.environment}-1"
  subnet_address_prefixes = ["10.0.1.0/26"]
}

module "networking-2" {
  source = "../../modules/networking"
  resource_group_name = "rg-${var.environment}"
  location = var.location
  vnet_name = "vnet-${var.environment}-2"
  vnet_address_space = ["10.1.0.0/16"]
  subnet_name = "subnet-${var.environment}-2"
  subnet_address_prefixes = ["10.1.1.0/26"]
}


module "compute" {
  source = "../../modules/compute"
  vm_name = "vm-${var.environment}"
  location = var.location
  resource_group_name = module.networking.resource_group_name
  subnet_id = module.networking.subnet_id
  admin_username = var.admin_username
  ssh_public_key = file("${path.module}/id_ed25519.pub")
}