# Minimalny jump-host VM (Debian 12)
resource "azurerm_linux_virtual_machine" "jump_host_vm" {
  name                            = "minimal-jump-host"
  location                        = data.azurerm_resource_group.rg.location
  resource_group_name             = data.azurerm_resource_group.rg.name
  size                            = "Standard_B1s" # 1 vCPU, 1 GB RAM - najtańsza opcja
  admin_username                  = "azureuser"
  disable_password_authentication = true

  # Debian 12 - lekki system dla jump-host
  source_image_id = data.azurerm_shared_image_version.jump_host.id

  secure_boot_enabled = true
  vtpm_enabled        = true

  # Minimalna konfiguracja jump-host z cloud-init
  custom_data = base64encode(file("cloud-init.yml"))

  admin_ssh_key {
    username   = "azureuser"
    public_key = file("~/.ssh/id_ed25519_az.pub")
  }

  os_disk {
    storage_account_type = "Standard_LRS"
    caching              = "ReadWrite"
  }

  network_interface_ids = [
    azurerm_network_interface.jump_host_nic.id
  ]

  tags = local.tags
}
