# ==============================================================================
# Variables Parametrizadas (Ítem II)
# ==============================================================================

variable "project_name" {
  description = "Nombre del proyecto para prefijos y etiquetado"
  type        = string
  default     = "auy1103-eft"
}

variable "environment" {
  description = "Entorno de despliegue (dev, qa, prod)"
  type        = string
  default     = "dev"

  validation {
    condition     = contains(["dev", "qa", "prod"], var.environment)
    error_message = "El entorno debe ser 'dev', 'qa' o 'prod'."
  }
}

variable "region" {
  description = "Región de despliegue en el proveedor cloud"
  type        = string
  default     = "us-east-1"
}

variable "instance_type" {
  description = "Tamaño de instancia (si es null, se calcula automáticamente según environment)"
  type        = string
  default     = null
}

variable "vpc_cidr" {
  description = "Bloque CIDR principal de la red virtual"
  type        = string
  default     = "10.0.0.0/16"
}

variable "enable_monitoring" {
  description = "Habilita monitoreo detallado de forma condicional"
  type        = bool
  default     = false
}

variable "extra_tags" {
  description = "Etiquetas adicionales opcionales"
  type        = map(string)
  default     = {}
}
