variable "name" {
  description = "Nombre del grupo de seguridad"
  type        = string
}

variable "description" {
  description = "Descripción del grupo de seguridad"
  type        = string
  default     = "Managed by Terraform"
}

variable "vpc_id" {
  description = "ID de la VPC donde se creará el grupo de seguridad"
  type        = string
}

variable "ingress_rules" {
  description = "Lista de reglas de entrada"
  type = list(object({
    description = string
    from_port   = number
    to_port     = number
    protocol    = string
    cidr_blocks = list(string)
  }))
  default = []
}

variable "tags" {
  description = "Etiquetas del recurso"
  type        = map(string)
  default     = {}
}
