variable "location" {
  description = "Region de Azure donde se desplegara la infraestructura"
  type        = string
  default     = "belgiumcentral"
}

variable "project_name" {
  description = "Nombre del proyecto"
  type        = string
  default     = "planificador-estudio"
}

variable "environment" {
  description = "Entorno de despliegue"
  type        = string
  default     = "dev"
}

variable "admin_ip" {
  description = "IP publica autorizada para acceder por SSH"
  type        = string
}

variable "ssh_public_key" {
  description = "Clave publica SSH"
  type        = string
  sensitive   = true
}
