# Użyj istniejącej Resource Group
data "azurerm_resource_group" "rg" {
  name = var.resource_group_name
}

# Użyj istniejących zasobów sieciowych z azpkbc-07a-vnet
data "azurerm_virtual_network" "vnet" {
  name                = "azpkbc-vnet"
  resource_group_name = data.azurerm_resource_group.rg.name
}

data "azurerm_subnet" "subnet" {
  name                 = "subnet-a"
  virtual_network_name = data.azurerm_virtual_network.vnet.name
  resource_group_name  = data.azurerm_resource_group.rg.name
}

data "azurerm_shared_image_version" "jump_host" {
  image_name          = "azpkbc-lab09b-jump-host"
  name                = "latest"
  gallery_name        = "shared_image_gallery"
  resource_group_name = data.azurerm_resource_group.rg.name
}

data "azurerm_client_config" "current" {}
