resource "azurerm_container_registry" "acr" {
  name                = var.acrname
  resource_group_name = var.rgname
  location            = var.location
  sku                 = var.acrsku
  admin_enabled       = false
  tags                = var.tags
}