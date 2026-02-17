output "resource_group_name" {
  value = azurerm_resource_group.this.name
}

output "VNet_id" {
  value = azurerm_virtual_network.this.id
}

output "subnet_id" {
  value = azurerm_subnet.this.id
}