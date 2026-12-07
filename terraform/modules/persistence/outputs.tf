
output "disk_id" {
  description = "Identificador del disco administrado"
  value       = azurerm_managed_disk.main.id
}
