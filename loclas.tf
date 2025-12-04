locals {
  unique_suffix = substr(data.azurerm_client_config.current.subscription_id, 0, 8) # uuid częściowy

  tags = merge(
    var.default_tags,
    {
      project = var.project
    }
  )
}
