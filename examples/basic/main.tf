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
  features {}
  subscription_id = var.subscription_id
}

module "curator" {
  source  = "on2itsecurity/curator/azurerm"
  version = "~> 1.0"

  auth_code           = var.auth_code
}
