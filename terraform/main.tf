

terraform {
  required_providers {
    local = {
      source  = "hashicorp/local"
      version = "~> 2.5"
    }
  }
}

provider "local" {}

variable "environment" {
  description = "Environment name"
  type        = string
  default     = "dev"
}

variable "app_name" {
  description = "Application name"
  type        = string
  default     = "week6-app"
}

resource "local_file" "application_config" {
  filename = "${path.module}/application-config.txt"

  content = <<-EOT
    Application: ${var.app_name}
    Environment: ${var.environment}
    Managed by: Terraform
  EOT
}

output "application_name" {
  value = var.app_name
}

output "environment" {
  value = var.environment
}

output "configuration_file" {
  value = local_file.application_config.filename
}
