
resource "azurerm_postgresql_flexible_server_database" "postgresql_flexible_db" {
  name                = var.name
  server_id          = var.server_id
  charset             = "UTF8"
  collation           = "English_United States.1252"
}