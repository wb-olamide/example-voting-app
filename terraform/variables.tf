variable "aws_region" {
  description = "AWS region for the capstone"
  type        = string
  default     = "us-east-1"
}

variable "project_name" {
  description = "Name used to identify capstone resources"
  type        = string
  default     = "voting-app-capstone"
}

variable "kubernetes_version" {
  description = "EKS Kubernetes version"
  type        = string
  default     = "1.37"
}

variable "admin_cidr_blocks" {
  description = "Public IP addresses allowed to access the EKS API"
  type        = list(string)
}