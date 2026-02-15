
variable "aws_region" {
  type        = string
  description = "AWS region"
  default     = "us-east-1"
}

variable "app_name" {
  type        = string
  description = "Application name"
  default     = "tekne_tools"
}

variable "environment" {
  default     = "prod"
  type        = string
  description = "Environment name"
}
