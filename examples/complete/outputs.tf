output "curator_vm_name" {
  description = "Name of the Curator virtual machine"
  value       = module.curator.vm_name
}

output "curator_public_ip" {
  description = "Public IP address of the Curator VM"
  value       = module.curator.public_ip
}

output "curator_private_ip" {
  description = "Private IP address of the Curator VM"
  value       = module.curator.private_ip
}

output "resource_group_name" {
  description = "Name of the resource group"
  value       = module.curator.resource_group_name
}

output "vnet_id" {
  description = "ID of the virtual network"
  value       = module.curator.vnet_id
}

output "subnet_id" {
  description = "ID of the subnet"
  value       = module.curator.subnet_id
}
