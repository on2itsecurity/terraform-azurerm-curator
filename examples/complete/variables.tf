variable "subscription_id" {
  description = "Azure subscription ID"
  type        = string
}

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

variable "vm_name" {
  description = "Name of the Curator virtual machine"
  type        = string
  default     = "vm-curator"
}

variable "auth_code" {
  description = "Curator auth code from the AUXO Portal"
  type        = string
  sensitive   = true
}

variable "nsg_allow_ips" {
  description = "Additional IP ranges allowed inbound access"
  type        = list(string)
  default     = []
}

variable "tags" {
  description = "Map of tags applied to all resources"
  type        = map(string)
  default = {
    ManagedBy = "Terraform"
  }
}
