# AUXO Curator -- Azure VM Module

Terraform/OpenTofu module for deploying an AUXO Curator appliance on Microsoft Azure. This module creates a Curator VM with a hardened network security group, virtual network, and public IP.

## Prerequisites

- Azure subscription
- Marketplace terms accepted for the ON2IT AUXO Curator image:
  ```bash
  az vm image terms accept --publisher on2it --offer auxo-curator --plan auxo-curator
  ```
- An auth code from the [AUXO Portal](https://soc.on2it.net)
- Terraform >= 1.6.0 or OpenTofu >= 1.6.0

## Usage

```hcl
module "curator" {
  source  = "on2itsecurity/curator/azurerm"
  version = "~> 1.0"

  auth_code           = var.auth_code
}
```

## Requirements

| Name                 | Version  |
| -------------------- | -------- |
| terraform / opentofu | >= 1.6.0 |
| azurerm              | >= 4.0.0 |

## Inputs

| Name                  | Description                                                        | Type           | Default                 | Required |
| --------------------- | ------------------------------------------------------------------ | -------------- | ----------------------- | -------- |
| location              | Azure region for deployment                                        | `string`       | `"westeurope"`          | no       |
| resource_group_name   | Name of the resource group                                         | `string`       | `"rg-curator"`          | no       |
| tags                  | Map of tags applied to all resources                               | `map(string)`  | `{}`                    | no       |
| vnet_name             | Name of the virtual network                                        | `string`       | `"vnet-curator"`        | no       |
| vnet_address_space    | Address space for the virtual network                              | `string`       | `"10.10.0.0/16"`        | no       |
| subnet_name           | Name of the subnet                                                 | `string`       | `"snet-curator"`        | no       |
| subnet_address_prefix | Address prefix for the subnet                                      | `string`       | `"10.10.1.0/24"`        | no       |
| vm_name               | Name of the Curator virtual machine                                | `string`       | `"vm-curator"`          | no       |
| vm_size               | Azure VM size for the Curator instance                             | `string`       | `"Standard_D4s_v5"`     | no       |
| private_ip_address    | Static private IP address for the VM                               | `string`       | `"10.10.1.10"`          | no       |
| nic_suffix            | Suffix for the network interface name                              | `string`       | `"eth0"`                | no       |
| nsg_name              | Name of the network security group                                 | `string`       | `"nsg-curator"`         | no       |
| nsg_allow_ips         | Additional IP ranges allowed inbound (ON2IT range always included) | `list(string)` | `[]`                    | no       |
| public_ip_prefix      | Prefix for the public IP resource name                             | `string`       | `"pip-curator"`         | no       |
| auth_code             | Curator auth code from the AUXO Portal                             | `string`       | n/a                     | **yes**  |
| image_version         | Version of the AUXO Curator marketplace image                      | `string`       | `"1.1.2"`               | no       |

## Outputs

| Name                | Description                          |
| ------------------- | ------------------------------------ |
| vm_name             | Name of the Curator virtual machine  |
| private_ip          | Private IP address of the Curator VM |
| public_ip           | Public IP address of the Curator VM  |
| resource_group_name | Name of the resource group           |
| resource_group_id   | ID of the resource group             |
| vnet_id             | ID of the virtual network            |
| subnet_id           | ID of the subnet                     |

## Network Security

The module creates a hardened NSG with least-privilege outbound rules:

- **DNS** (UDP 53) to Cloudflare and Google resolvers
- **NTP** (UDP 123) to Cloudflare time servers
- **HTTPS** (TCP 443) to AUXO platform (185.46.232.0/22)
- **NATS** (TCP 4222) to AUXO platform (185.46.232.0/22)
- **Azure Storage** (TCP 443) via service tag
- **Deny all** other outbound traffic

The ON2IT platform range (185.46.232.0/22) is always included in the inbound allow rule. Additional IP ranges can be added via `nsg_allow_ips`.

## Examples

- [Basic](https://github.com/on2itsecurity/terraform-azurerm-curator/tree/main/examples/basic) -- Minimal deployment with required variables only
- [Complete](https://github.com/on2itsecurity/terraform-azurerm-curator/tree/main/examples/complete) -- Full deployment with all options

## License

MIT
