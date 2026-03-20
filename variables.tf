variable "project_name" {
  description = "Project name used for naming resources"
  type        = string
}

variable "environment" {
  description = "Environment name. Usually derived from workspace, but can be used for tags"
  type        = string
  default     = "default"
}

variable "primary_region" {
  description = "Primary AWS region"
  type        = string
}

variable "secondary_region" {
  description = "Secondary AWS region used by aliased provider"
  type        = string
}

variable "vpc_id" {
  description = "Existing VPC ID where resources will be created"
  type        = string
}

variable "subnet_id" {
  description = "Existing subnet ID where EC2 instance will be created"
  type        = string
}

variable "allowed_ssh_cidr" {
  description = "CIDR block allowed to SSH to instance"
  type        = string
}

variable "ami_id" {
  description = "AMI ID for EC2 instance in primary region"
  type        = string
}

variable "key_name" {
  description = "Existing AWS key pair name for EC2 access"
  type        = string
}

variable "instance_type_by_workspace" {
  description = "Map of workspace to EC2 instance type"
  type        = map(string)

  default = {
    default = "t2.micro"
    dev     = "t2.micro"
    prod    = "t3.small"
  }
}
