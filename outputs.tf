output "jump_host_private_ip" {
  description = "Prywatny adres IP jump-host"
  value       = azurerm_network_interface.jump_host_nic.private_ip_address
}

# Outputs - informacje potrzebne do połączenia
output "jump_host_public_ip" {
  description = "Publiczny adres IP jump-host"
  value       = azurerm_public_ip.jump_host_pip.ip_address
}

output "ssh_connection_command_fqdn" {
  description = "Komenda SSH po FQDN do połączenia z jump-host"
  value       = "ssh -i ~/.ssh/id_ed25519_az azureuser@${azurerm_public_ip.jump_host_pip.fqdn}"
}

output "ssh_connection_command_ip" {
  description = "Komenda SSH do połączenia z jump-host"
  value       = "ssh -i ~/.ssh/id_ed25519_az azureuser@${azurerm_public_ip.jump_host_pip.ip_address}"
}
