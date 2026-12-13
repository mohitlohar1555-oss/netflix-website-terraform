variable "aws_region" {
  description = "AWS region for the website bucket."
  type        = string
  default     = "ap-south-1"
}

variable "project_name" {
  description = "Prefix used for the globally unique S3 bucket name."
  type        = string
  default     = "netflix-frontend"
}

variable "environment" {
  description = "Deployment environment tag."
  type        = string
  default     = "dev"
}
