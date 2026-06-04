output "app_bucket_id" {
  description = "The ID of the S3 bucket created for the app"
  value       = module.app_infra.bucket_id
}

output "app_dynamodb_arn" {
  description = "The ARN of the DynamoDB table"
  value       = module.app_infra.dynamodb_table_arn
}

output "app_sqs_url" {
  description = "The URL of the SQS queue"
  value       = module.app_infra.sqs_queue_url
}

output "app_sns_arn" {
  description = "The ARN of the SNS topic"
  value       = module.app_infra.sns_topic_arn
}

output "app_ec2_id" {
  description = "The ID of the EC2 instance"
  value       = module.app_infra.ec2_instance_id
}