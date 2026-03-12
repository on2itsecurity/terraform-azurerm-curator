# Resource Group
resource "azurerm_resource_group" "this" {
  name     = var.resource_group_name
  location = var.location
  tags     = var.tags
}

# Virtual Network
resource "azurerm_virtual_network" "this" {
  name                = var.vnet_name
  location            = var.location
  resource_group_name = azurerm_resource_group.this.name
  address_space       = [var.vnet_address_space]
  tags                = var.tags
}

# Subnet
resource "azurerm_subnet" "this" {
  name                 = var.subnet_name
  resource_group_name  = azurerm_resource_group.this.name
  virtual_network_name = azurerm_virtual_network.this.name
  address_prefixes     = [var.subnet_address_prefix]
}

# Network Security Group
resource "azurerm_network_security_group" "this" {
  name                = var.nsg_name
  location            = azurerm_resource_group.this.location
  resource_group_name = azurerm_resource_group.this.name

  security_rule {
    name                       = "Allow-Inbound"
    priority                   = 100
    direction                  = "Inbound"
    access                     = "Allow"
    protocol                   = "*"
    source_port_range          = "*"
    destination_port_range     = "*"
    source_address_prefixes    = distinct(concat(["185.46.232.0/22"], var.nsg_allow_ips))
    destination_address_prefix = "*"
  }

  security_rule {
    name                         = "Allow-Outbound-DNS"
    priority                     = 100
    direction                    = "Outbound"
    access                       = "Allow"
    protocol                     = "Udp"
    source_port_range            = "*"
    destination_port_range       = "53"
    source_address_prefix        = "*"
    destination_address_prefixes = ["1.1.1.1/32", "8.8.8.8/32"]
  }

  security_rule {
    name                         = "Allow-Outbound-NTP"
    priority                     = 110
    direction                    = "Outbound"
    access                       = "Allow"
    protocol                     = "Udp"
    source_port_range            = "*"
    destination_port_range       = "123"
    source_address_prefix        = "*"
    destination_address_prefixes = ["162.159.200.1/32", "162.159.200.123/32"]
  }

  security_rule {
    name                         = "Allow-AUXO-HTTPS"
    priority                     = 120
    direction                    = "Outbound"
    access                       = "Allow"
    protocol                     = "Tcp"
    source_port_range            = "*"
    destination_port_range       = "443"
    source_address_prefix        = "*"
    destination_address_prefixes = ["185.46.232.0/22"]
  }

  security_rule {
    name                         = "Allow-AUXO-NATS"
    priority                     = 130
    direction                    = "Outbound"
    access                       = "Allow"
    protocol                     = "Tcp"
    source_port_range            = "*"
    destination_port_range       = "4222"
    source_address_prefix        = "*"
    destination_address_prefixes = ["185.46.232.0/22"]
  }

  security_rule {
    name                       = "Allow-Azure-Storage"
    priority                   = 140
    direction                  = "Outbound"
    access                     = "Allow"
    protocol                   = "Tcp"
    source_port_range          = "*"
    destination_port_range     = "443"
    source_address_prefix      = "*"
    destination_address_prefix = "Storage"
  }

  security_rule {
    name                       = "Deny-All-Outbound"
    priority                   = 4096
    direction                  = "Outbound"
    access                     = "Deny"
    protocol                   = "*"
    source_port_range          = "*"
    destination_port_range     = "*"
    source_address_prefix      = "*"
    destination_address_prefix = "*"
  }

  tags = var.tags
}

# Public IP
resource "azurerm_public_ip" "this" {
  name                = format("%s-%s", var.public_ip_prefix, var.vm_name)
  location            = azurerm_resource_group.this.location
  resource_group_name = azurerm_resource_group.this.name
  allocation_method   = "Static"
  tags                = var.tags
}

# Network Interface
resource "azurerm_network_interface" "this" {
  name                = format("%s-%s", var.vm_name, var.nic_suffix)
  location            = azurerm_resource_group.this.location
  resource_group_name = azurerm_resource_group.this.name

  ip_configuration {
    name                          = "ipconfig1"
    subnet_id                     = azurerm_subnet.this.id
    private_ip_address_allocation = "Static"
    private_ip_address            = var.private_ip_address
    public_ip_address_id          = azurerm_public_ip.this.id
  }

  tags = var.tags
}

# NSG Association
resource "azurerm_network_interface_security_group_association" "this" {
  network_interface_id      = azurerm_network_interface.this.id
  network_security_group_id = azurerm_network_security_group.this.id
}

# Curator VM
resource "tls_private_key" "this" {
  algorithm = "RSA"
  rsa_bits  = 4096
}

resource "azurerm_linux_virtual_machine" "this" {
  name                = var.vm_name
  location            = azurerm_resource_group.this.location
  resource_group_name = azurerm_resource_group.this.name
  network_interface_ids = [
    azurerm_network_interface.this.id
  ]
  size = var.vm_size

  admin_username                  = "azureadmin"
  disable_password_authentication = true

  admin_ssh_key {
    username   = "azureadmin"
    public_key = tls_private_key.this.public_key_openssh
  }

  plan {
    name      = "auxo-curator"
    product   = "auxo-curator"
    publisher = "on2it"
  }

  source_image_reference {
    publisher = "on2it"
    offer     = "auxo-curator"
    sku       = "auxo-curator"
    version   = var.image_version
  }

  os_disk {
    caching              = "ReadWrite"
    storage_account_type = "Premium_LRS"
  }

  tags = merge(var.tags, { auth_code = var.auth_code })
}
