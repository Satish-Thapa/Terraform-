resource "aws_s3_bucket" "test-bucket" {
  bucket = var.s3_name
}


resource "aws_instance" "app_server" {
  ami           = "ami-12345678"
  instance_type = "t2.micro"

  tags = {
    Name = "learn-terraform"
  }
}

data "aws_s3_bucket" "test" {
  bucket =  var.s3_name
}

output "bucket_id" {
  value = data.aws_s3_bucket.test.id
}