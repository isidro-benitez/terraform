# ==============================================================================
# Configuración de Terraform, Providers y Backend (IE2.3.1)
# ==============================================================================

terraform {
  required_version = ">= 1.5.0"

  required_providers {
    # Descomentar el provider correspondiente a tu entorno de evaluación:

    # aws = {
    #   source  = "hashicorp/aws"
    #   version = "~> 5.0"
    # }

    # azurerm = {
    #   source  = "hashicorp/azurerm"
    #   version = "~> 3.0"
    # }
  }

  # ----------------------------------------------------------------------------
  # Backend Remoto (IE2.3.1)
  # Nota: Los bloques backend no aceptan variables; configurar valores literales
  # o pasar mediante -backend-config="backend.hcl" en `terraform init`.
  # ----------------------------------------------------------------------------

  # Ejemplo AWS S3:
  # backend "s3" {
  #   bucket         = "mi-bucket-tfstate-auy1103"
  #   key            = "eft/terraform.tfstate"
  #   region         = "us-east-1"
  #   encrypt        = true
  #   # dynamodb_table = "terraform-locks"
  # }

  # Ejemplo Azure Storage Account:
  # backend "azurerm" {
  #   resource_group_name  = "rg-tfstate"
  #   storage_account_name = "sttfstateauy1103"
  #   container_name       = "tfstate"
  #   key                  = "eft.terraform.tfstate"
  # }
}

# provider "aws" {
#   region = var.region
# }

# provider "azurerm" {
#   features {}
# }
