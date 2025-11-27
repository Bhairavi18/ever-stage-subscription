resource "azurerm_private_dns_zone" "private_dns_zone" {
  name                = var.private_dns_zone_name
  resource_group_name = var.private_dns_zone_rg_name
}

resource "azurerm_private_dns_zone_virtual_network_link" "private_dns_zone_virtual_network_link" {
  name                  = var.private_dns_zone_virtual_network_link
  private_dns_zone_name = azurerm_private_dns_zone.private_dns_zone.name
  virtual_network_id    = var.private_dns_zone_virtual_network_link_virtual_network_id
  resource_group_name   = azurerm_private_dns_zone.private_dns_zone.resource_group_name
}

resource "azurerm_postgresql_flexible_server" "postgresql_flexible_server" {
  name                          = var.name
  resource_group_name           = var.rg_name
  location                      = var.location
  version                       = var.pg_version
  delegated_subnet_id           = var.delegated_subnet_id
  private_dns_zone_id           = azurerm_private_dns_zone.private_dns_zone.id
  public_network_access_enabled = false
  
  # Both Entra ID and password authentication enabled
  authentication {
    active_directory_auth_enabled = true
    password_auth_enabled         = true  # Enable both authentication methods
  }

  # Local administrator credentials (for password auth)
  administrator_login    = var.administrator_login
  administrator_password = var.administrator_password

  storage_mb            = var.storage_mb
  storage_tier          = var.storage_tier
  sku_name              = var.sku_name
  tags                  = var.tags

  depends_on = [
    azurerm_private_dns_zone.private_dns_zone, 
    azurerm_private_dns_zone_virtual_network_link.private_dns_zone_virtual_network_link
  ]
  
  lifecycle {
    ignore_changes = [zone, authentication[0].tenant_id]
  }
}

# Azure AD Administrator for PostgreSQL (Entra ID)
resource "azurerm_postgresql_flexible_server_active_directory_administrator" "aad_admins" {
  for_each = { for admin in var.aad_admins : admin.principal_name => admin }

  server_name         = azurerm_postgresql_flexible_server.postgresql_flexible_server.name
  resource_group_name = var.rg_name
  tenant_id           = each.value.tenant_id
  object_id           = each.value.object_id
  principal_name      = each.value.principal_name
  principal_type      = each.value.principal_type

  depends_on = [azurerm_postgresql_flexible_server.postgresql_flexible_server]
  
}