terraform {
  required_version = ">= 1.6.0"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
    local = {
      source  = "hashicorp/local"
      version = "~> 2.4"
    }
  }

  # Optional remote state configuration:
  # Uncomment and configure this block to store state in AWS S3 with DynamoDB locking.
  #
  # backend "s3" {
  #   bucket         = "splitwise-terraform-state-bucket"
  #   key            = "prod/terraform.tfstate"
  #   region         = "ap-south-1"
  #   dynamodb_table = "splitwise-terraform-locks"
  #   encrypt        = true
  # }
}
