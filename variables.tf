variable "location" {
  description = "Azure region for deployment"
  type        = string
  default     = "westeurope"
}

variable "resource_group_name" {
  description = "Name of the resource group"
  type        = string
  default     = "rg-curator"
}

variable "tags" {
  description = "Map of tags applied to all resources"
  type        = map(string)
  default     = {}
}

# Networking
variable "vnet_name" {
  description = "Name of the virtual network"
  type        = string
  default     = "vnet-curator"
}

variable "vnet_address_space" {
  description = "Address space for the virtual network"
  type        = string
  default     = "10.10.0.0/16"
}

variable "subnet_name" {
  description = "Name of the subnet"
  type        = string
  default     = "snet-curator"
}

variable "subnet_address_prefix" {
  description = "Address prefix for the subnet"
  type        = string
  default     = "10.10.1.0/24"
}

# VM
variable "vm_name" {
  description = "Name of the Curator virtual machine"
  type        = string
  default     = "vm-curator"
}

variable "vm_size" {
  description = "Azure VM size for the Curator instance"
  type        = string
  default     = "Standard_D4s_v5"
}

variable "private_ip_address" {
  description = "Static private IP address for the VM (must be within subnet range)"
  type        = string
  default     = "10.10.1.10"
}

variable "nic_suffix" {
  description = "Suffix for the network interface name"
  type        = string
  default     = "eth0"
}

# Security
variable "nsg_name" {
  description = "Name of the network security group"
  type        = string
  default     = "nsg-curator"
}

variable "nsg_allow_ips" {
  description = "Additional IP ranges allowed inbound access (ON2IT range 185.46.232.0/22 is always included)"
  type        = list(string)
  default     = []
}

variable "public_ip_prefix" {
  description = "Prefix for the public IP resource name"
  type        = string
  default     = "pip-curator"
}

# Curator
variable "auth_code" {
  description = "Curator auth code from the AUXO Portal (only used during initial deployment)"
  type        = string
  sensitive   = true
}

variable "image_version" {
  description = "Version of the AUXO Curator marketplace image"
  type        = string
  default     = "1.1.2"
}
