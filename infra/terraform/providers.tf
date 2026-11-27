provider "aws" {
  region = var.aws_region

  default_tags {
    tags = {
      Project     = "splitwise"
      Environment = var.environment
      ManagedBy   = "terraform"
    }
  }
}
