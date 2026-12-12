# ==============================================================================
# Outputs para Verificación de Resultados (Ítem I)
# ==============================================================================

output "name_prefix" {
  description = "Prefijo estandarizado generado con funciones internas"
  value       = local.name_prefix
}

output "resolved_instance_type" {
  description = "Tipo de instancia resuelto según entorno o variable explícita"
  value       = local.resolved_instance_type
}

output "calculated_public_subnets" {
  description = "Subredes calculadas dinámicamente con cidrsubnet()"
  value       = local.public_subnets
}

output "common_tags" {
  description = "Mapa final de etiquetas aplicadas"
  value       = local.common_tags
}
