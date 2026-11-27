variable "aws_region" {
  description = "AWS region forSplitwise deployment"
  type        = string
  default     = "ap-south-1"
}

variable "environment" {
  description = "Deployment environment name"
  type        = string
  default     = "production"
}

variable "admin_cidr" {
  description = "IPv4 CIDR block allowed for administrative access (SSH port 22 and Nagios UI port 80). Example: '203.0.113.45/32'"
  type        = string
}

variable "public_key_path" {
  description = "Local path to the SSH public key for EC2 key pair (e.g., ~/.ssh/id_rsa.pub or ~/.ssh/splitwise.pub)"
  type        = string
}

variable "key_name" {
  description = "Name of the EC2 key pair created in AWS"
  type        = string
  default     = "splitwise-deployer-key"
}

variable "vpc_cidr" {
  description = "VPC CIDR block"
  type        = string
  default     = "10.0.0.0/16"
}

variable "public_subnet_cidr" {
  description = "Public subnet CIDR block"
  type        = string
  default     = "10.0.1.0/24"
}

variable "app_instance_type" {
  description = "EC2 instance type for app-server"
  type        = string
  default     = "t3.micro"
}

variable "monitor_instance_type" {
  description = "EC2 instance type for monitor-server"
  type        = string
  default     = "t3.micro"
}

variable "root_volume_size" {
  description = "Root EBS volume size in GB"
  type        = number
  default     = 20
}

variable "domain_name" {
  description = "Optional domain name for Splitwise frontend (e.g. splitwise.example.com)"
  type        = string
  default     = ""
}
