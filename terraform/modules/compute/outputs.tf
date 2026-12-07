
output "vm_id" {
  description = "Identificador de la maquina virtual"
  value       = azurerm_linux_virtual_machine.main.id
}

output "public_ip" {
  description = "Direccion IP publica de la maquina virtual"
  value       = azurerm_public_ip.main.ip_address
}

output "private_ip" {
  description = "Direccion IP privada de la maquina virtual"
  value       = azurerm_network_interface.main.private_ip_address
}
