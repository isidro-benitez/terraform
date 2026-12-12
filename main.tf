# ==============================================================================
# Recursos Principales y Módulos (IL4.1 / IE3.1)
# ==============================================================================

# ------------------------------------------------------------------------------
# Ejemplo de Módulo del Registro Público de Terraform (IL4.1.1 / IL4.1.2)
# Fuente: https://registry.terraform.io/modules/terraform-aws-modules/vpc/aws/latest
# ------------------------------------------------------------------------------
# module "vpc" {
#   source  = "terraform-aws-modules/vpc/aws"
#   version = "~> 5.0"
#
#   name = "${local.name_prefix}-vpc"
#   cidr = var.vpc_cidr
#
#   azs            = slice(data.aws_availability_zones.available.names, 0, 2)
#   public_subnets = local.public_subnets
#
#   tags = local.common_tags
# }

# ------------------------------------------------------------------------------
# Ejemplo de Módulo Local Refactorizado (Ítem II)
# ------------------------------------------------------------------------------
# module "web_security" {
#   source = "./modules/security"
#
#   name        = "${local.name_prefix}-web-sg"
#   description = "Reglas de acceso HTTP/HTTPS"
#   vpc_id      = module.vpc.vpc_id
#   ingress_rules = [
#     {
#       description = "HTTP"
#       from_port   = 80
#       to_port     = 80
#       protocol    = "tcp"
#       cidr_blocks = ["0.0.0.0/0"]
#     }
#   ]
#   tags = local.common_tags
# }
