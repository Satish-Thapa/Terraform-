# 1. S3 Bucket
# Used for storing application assets like images or documents.
resource "aws_s3_bucket" "app_bucket" {
  bucket = var.bucket_name
  
  tags = {
    Environment = var.environment
    Name        = "${var.environment}-app-bucket"
  }
}

# 2. DynamoDB Table
# A NoSQL database table for fast, predictable performance.
resource "aws_dynamodb_table" "app_table" {
  name         = var.dynamodb_table_name
  billing_mode = "PAY_PER_REQUEST" # Free tier friendly billing mode
  hash_key     = "UserId"

  attribute {
    name = "UserId"
    type = "S" # String type
  }

  tags = {
    Environment = var.environment
    Name        = "${var.environment}-app-table"
  }
}

# 3. SQS Queue
# A message queue for decoupling application components.
resource "aws_sqs_queue" "app_queue" {
  name                      = "${var.environment}-app-queue"
  delay_seconds             = 0
  max_message_size          = 262144
  message_retention_seconds = 86400 # 1 day
  receive_wait_time_seconds = 10

  tags = {
    Environment = var.environment
  }
}

# 4. SNS Topic
# A pub/sub messaging topic for broadcasting events.
resource "aws_sns_topic" "app_topic" {
  name = "${var.environment}-app-notifications"

  tags = {
    Environment = var.environment
  }
}

# 5. EC2 Instance
# A virtual server in the cloud to run your application.
resource "aws_instance" "app_server" {
  ami           = var.ami_id
  instance_type = var.instance_type
  subnet_id     = var.subnet_id

  tags = {
    Name        = "${var.environment}-app-server"
    Environment = var.environment
  }
}
