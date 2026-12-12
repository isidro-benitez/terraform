# ==============================================================================
# Funciones Internas y Condicionales (IE5.2.1 / IE5.2.2)
# ==============================================================================

locals {
  # 1. Formateo de nombres estandarizado con lower() y format()
  name_prefix = lower(format("%s-%s", var.project_name, var.environment))

  # 2. Selección condicional de tamaño de instancia con coalesce() y lookup()
  default_instance_sizes = {
    dev  = "t3.micro"
    qa   = "t3.small"
    prod = "t3.medium"
  }
  resolved_instance_type = coalesce(
    var.instance_type,
    lookup(local.default_instance_sizes, var.environment, "t3.micro")
  )

  # 3. Cálculo dinámico de subredes con cidrsubnet()
  public_subnets = [
    cidrsubnet(var.vpc_cidr, 8, 1),
    cidrsubnet(var.vpc_cidr, 8, 2),
  ]

  # 4. Unificación de etiquetas con merge()
  common_tags = merge(
    {
      Project     = var.project_name
      Environment = var.environment
      ManagedBy   = "Terraform"
    },
    var.extra_tags
  )
}
