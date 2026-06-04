resource "aws_s3_bucket" "test-bucket" {
  bucket = "my-bucket"
}

resource "aws_instance" "app_server" {
  ami           = "ami-12345678"
  instance_type = "t2.micro"

  tags = {
    Name = "learn-terraform"
  }
}

data "aws_s3_bucket" "test" {
  bucket = "my-bucket"
}

output "bucket_id" {
  value = data.aws_s3_bucket.test.id
}