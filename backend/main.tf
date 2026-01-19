provider "aws" {
  region = "us-east-1"
}

resource "aws_s3_bucket" "example" {
    bucket = "demo-tf-eks-ani-bucket"
    
    lifecycle {
    prevent_destroy = false 
    }
}

resource "aws_dynamodb_table" "example" {
  name         = "demo-tf-eks-ani-lock"
  billing_mode = "PAY_PER_REQUEST"
  hash_key     = "LockID"

  attribute {
    name = "LockID"
    type = "S"
  }

  lifecycle {
    prevent_destroy = false 
  }
}
