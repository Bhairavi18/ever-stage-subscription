output "id" {
  value       = azurerm_postgresql_flexible_server.postgresql_flexible_server.id
  description = "The id of the newly created PostgreSQL Flexible Server"
}

output "name" {
  value       = azurerm_postgresql_flexible_server.postgresql_flexible_server.name
  description = "The name of the newly created PostgreSQL Flexible Server"
}

output "fqdn" {
  value       = azurerm_postgresql_flexible_server.postgresql_flexible_server.fqdn
  description = "The fully qualified domain name of the PostgreSQL Flexible Server"
}

output "administrator_login" {
  value       = azurerm_postgresql_flexible_server.postgresql_flexible_server.administrator_login
  description = "The administrator login name"
}

output "aad_admin_configured" {
  value       = length(var.aad_admins) > 0
  description = "Whether Azure AD authentication is configured"
}