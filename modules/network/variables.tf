variable "name" {
  description = "Security group name"
  type        = string
}

variable "vpc_id" {
  description = "VPC ID where security group will be created"
  type        = string
}

variable "allowed_ssh_cidr" {
  description = "CIDR block allowed for ingress"
  type        = string
}

variable "ingress_ports" {
  description = "List of ingress ports to open"
  type        = list(number)
}

variable "tags" {
  description = "Tags to apply"
  type        = map(string)
  default     = {}
}

