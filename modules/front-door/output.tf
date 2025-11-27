output "front_door_id" {
  description = "The ID of the Front Door profile"
  value       = azurerm_cdn_frontdoor_profile.main.id
}

output "front_door_name" {
  description = "The name of the Front Door profile"
  value       = azurerm_cdn_frontdoor_profile.main.name
}

output "front_door_endpoint" {
  description = "The endpoint hostname of the Front Door"
  value       = azurerm_cdn_frontdoor_endpoint.main.host_name
}

output "frontend_endpoint_id" {
  description = "The ID of the frontend endpoint"
  value       = azurerm_cdn_frontdoor_endpoint.main.id
}

output "origin_group_id" {
  description = "The ID of the origin group"
  value       = azurerm_cdn_frontdoor_origin_group.main.id
}

output "origin_id" {
  description = "The ID of the origin"
  value       = azurerm_cdn_frontdoor_origin.main.id
}

output "route_id" {
  description = "The ID of the routing rule"
  value       = azurerm_cdn_frontdoor_route.main.id
}
