output "vm_id" {
  value = azurerm_linux_virtual_machine.this.id
}

output "principal_id" {
  value = try(azurerm_linux_virtual_machine.this.identity[0].principal_id,null)
}

output "public_id" {
  value = azurerm_linux_virtual_machine.this.public_ip_address
}