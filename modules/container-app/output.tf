output "container_app_id" {
  value = azurerm_container_app.con-app.id
}

output "container_app_fqdn" {
  value = azurerm_container_app.con-app.latest_revision_fqdn
}

output "environment_id" {
  value = azurerm_container_app_environment.con-env-app.id
}