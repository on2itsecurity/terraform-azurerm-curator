terraform {
  required_version = ">= 1.6.0"

  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "~> 4.0"
    }
  }
}

provider "azurerm" {
  features {
    resource_group {
      prevent_deletion_if_contains_resources = false
    }
  }
  subscription_id = var.subscription_id
}

module "curator" {
  source  = "on2itsecurity/curator/azurerm"
  version = "~> 1.0"

  location            = var.location
  resource_group_name = var.resource_group_name
  vm_name             = var.vm_name
  auth_code           = var.auth_code

  vnet_name             = "vnet-curator"
  vnet_address_space    = "10.10.0.0/16"
  subnet_name           = "snet-curator"
  subnet_address_prefix = "10.10.1.0/24"
  private_ip_address    = "10.10.1.10"

  nsg_name      = "nsg-curator"
  nsg_allow_ips = var.nsg_allow_ips

  tags = var.tags
}
