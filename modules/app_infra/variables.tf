# The name of the S3 bucket to create for the application
variable "bucket_name" {
  description = "Name of the S3 bucket for the app"
  type        = string
}

# The name of the DynamoDB table to create
variable "dynamodb_table_name" {
  description = "Name of the DynamoDB table"
  type        = string
  default     = "app-state-table"
}

# Environment prefix (e.g., dev, prod)
variable "environment" {
  description = "The deployment environment"
  type        = string
  default     = "dev"
}

# Subnet ID for the EC2 instance
variable "subnet_id" {
  description = "The Subnet ID to launch the EC2 instance in"
  type        = string
}

# AMI ID for the EC2 instance
variable "ami_id" {
  description = "The AMI ID to use for the EC2 instance"
  type        = string
}

# Instance type for the EC2 instance
variable "instance_type" {
  description = "The EC2 instance type"
  type        = string
  default     = "t2.micro"
}
