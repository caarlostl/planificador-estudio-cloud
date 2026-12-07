
output "nsg_id" {
  description = "Identificador del grupo de seguridad"
  value       = azurerm_network_security_group.main.id
}
