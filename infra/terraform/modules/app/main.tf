
variable "app_name" { type = string }
variable "environment" { type = string }

# Placeholder module – replace with real resources
resource "null_resource" "example" {
  triggers = {
    app_name    = var.app_name
    environment = var.environment
  }
}

output "app_name" {
  value = var.app_name
}
