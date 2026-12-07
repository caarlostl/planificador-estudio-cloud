
output "subnet_id" {
  description = "Identificador de la subred publica"
  value       = azurerm_subnet.public.id
}

output "private_subnet_id" {
  description = "Identificador de la subred privada"
  value       = azurerm_subnet.private.id
}

output "virtual_network_id" {
  description = "Identificador de la red virtual"
  value       = azurerm_virtual_network.main.id
}
