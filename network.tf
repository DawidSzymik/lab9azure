resource "azurerm_network_security_group" "jump_host_nsg" {
  name                = "nsg-minimal-jump-host"
  location            = data.azurerm_resource_group.rg.location
  resource_group_name = data.azurerm_resource_group.rg.name

  security_rule {
    name                       = "SSH"
    priority                   = 1001
    direction                  = "Inbound"
    access                     = "Allow"
    protocol                   = "Tcp"
    source_port_range          = "*"
    source_address_prefix      = "*"
    destination_port_range     = "22"
    destination_address_prefix = "*" # VM specific
  }

  tags = merge(local.tags, {
    Name = "minimal-jump-host"
  })
}


# Jump-host ma własną NSG przypisaną do network interface (VM-level).
# To zapewnia niezależność projektów - każdy może mieć swoją konfigurację firewall.
#
# VM-level NSG ma wyższy priorytet niż subnet-level NSG (jeśli jakieś istnieją).
# Jump-host ma public IP, więc jest dostępny przez SSH z internetu.
# ==============================================================================

# Jump-host używa swojej własnej NSG na poziomie VM (network interface)

resource "azurerm_public_ip" "jump_host_pip" {
  name                = "pip-minimal-jump-host"
  location            = data.azurerm_resource_group.rg.location
  resource_group_name = data.azurerm_resource_group.rg.name
  allocation_method   = "Static"
  sku                 = "Standard"

  domain_name_label = join("-", [var.project, local.unique_suffix])

  tags = local.tags
}

resource "azurerm_network_interface" "jump_host_nic" {
  name                = "nic-minimal-jump-host"
  location            = data.azurerm_resource_group.rg.location
  resource_group_name = data.azurerm_resource_group.rg.name

  ip_configuration {
    name                          = "ipconfig-jump-host"
    subnet_id                     = data.azurerm_subnet.subnet.id
    private_ip_address_allocation = "Dynamic"
    public_ip_address_id          = azurerm_public_ip.jump_host_pip.id
  }

  tags = local.tags
}

# Przypisanie jump-host VM do swojej własnej NSG
resource "azurerm_network_interface_security_group_association" "jump_host_nsg_assoc" {
  network_interface_id      = azurerm_network_interface.jump_host_nic.id
  network_security_group_id = azurerm_network_security_group.jump_host_nsg.id
}
