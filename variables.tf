variable "environment" {
  description = "The environment name to be used as a prefix for resources"
  type        = string
  default     = "dev"
}

variable "app_name" {
  description = "The name of the application"
  type        = string
  default     = "myapp"
}

variable "region" {
  description = "The AWS region"
  type        = string
  default     = "us-east-1"
}