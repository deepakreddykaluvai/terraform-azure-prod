resource "azurerm_resource_group" "this" {
  location = var.location
  name = var.resource_group_name
}

resource "azurerm_virtual_network" "this" {
  resource_group_name = azurerm_resource_group.this.name
  location = var.location
  name = var.vnet_name
  address_space = var.vnet_address_space
}

resource "azurerm_subnet" "this" {
  name = var.subnet_name
  resource_group_name = azurerm_resource_group.this.name
  virtual_network_name = azurerm_virtual_network.this.name
  address_prefixes = var.subnet_address_prefixes
}

resource "azurerm_network_security_group" "this" {
  name = "${var.subnet_name}-nsg"
  resource_group_name = azurerm_resource_group.this.name
  location = var.location
  security_rule {
    name                       = "AllowSSH"
    priority                   = 100
    direction                  = "Inbound"
    access                     = "Allow"
    protocol                   = "Tcp"
    source_port_range          = "*"
    destination_port_range     = "22"
    source_address_prefix      = "*"
    destination_address_prefix = "*"
  }
}

resource "azurerm_subnet_network_security_group_association" "this" {
  subnet_id = azurerm_subnet.this.id
  network_security_group_id = azurerm_network_security_group.this.id
}
