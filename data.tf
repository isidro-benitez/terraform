# ==============================================================================
# Data Sources (IE3.1.2)
# Recopilar información de recursos ya existentes en la nube.
# ==============================================================================

# Ejemplo AWS: Obtener zonas de disponibilidad activas
# data "aws_availability_zones" "available" {
#   state = "available"
# }

# Ejemplo AWS: Obtener última AMI de Amazon Linux 2023
# data "aws_ami" "amazon_linux" {
#   most_recent = true
#   owners      = ["amazon"]
#
#   filter {
#     name   = "name"
#     values = ["al2023-ami-*-x86_64"]
#   }
# }

# Ejemplo Azure: Obtener Resource Group existente
# data "azurerm_resource_group" "existing" {
#   name = "rg-existente"
# }
