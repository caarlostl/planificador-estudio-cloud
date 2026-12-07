output "resource_group_name" {
  description = "Nombre del grupo de recursos"
  value       = azurerm_resource_group.main.name
}

output "virtual_machine_public_ip" {
  description = "IP publica de la maquina virtual"
  value       = module.compute.public_ip
}

output "virtual_machine_private_ip" {
  description = "IP privada de la maquina virtual"
  value       = module.compute.private_ip
}

output "virtual_machine_id" {
  description = "Identificador de la maquina virtual"
  value       = module.compute.vm_id
}

output "managed_disk_id" {
  description = "Identificador del disco adicional"
  value       = module.persistence.disk_id
}
