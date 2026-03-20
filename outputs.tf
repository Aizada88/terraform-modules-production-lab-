output "primary_security_group_id" {
  description = "Security group ID from primary region module"
  value       = module.network_primary.security_group_id
}

output "secondary_security_group_id" {
  description = "Security group ID from secondary region module"
  value       = module.network_secondary.security_group_id
}

output "instance_id" {
  description = "EC2 instance ID from compute module"
  value       = module.compute.instance_id
}

output "instance_public_ip" {
  description = "Elastic IP attached to the instance"
  value       = aws_eip.this.public_ip
}

output "workspace_name" {
  description = "Current Terraform workspace"
  value       = terraform.workspace
}
