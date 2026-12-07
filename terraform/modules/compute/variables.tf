
variable "project_name" {
  type = string
}

variable "environment" {
  type = string
}

variable "location" {
  type = string
}

variable "resource_group_name" {
  type = string
}

variable "subnet_id" {
  type = string
}

variable "nsg_id" {
  type = string
}

variable "admin_username" {
  description = "Usuario administrador de la maquina virtual"
  type        = string
  default     = "azureuser"
}

variable "ssh_public_key" {
  description = "Clave publica SSH para acceder a la maquina virtual"
  type        = string
  sensitive   = true
}
