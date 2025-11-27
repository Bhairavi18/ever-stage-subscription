# Create Front Door Profile
resource "azurerm_cdn_frontdoor_profile" "main" {
  name                = var.front_door_name
  resource_group_name = var.resource_group_name
  sku_name            = var.sku
  tags = {
    Environment = var.environment
  }
}

# Create Front Door Endpoint
resource "azurerm_cdn_frontdoor_endpoint" "main" {
  name                     = var.frontend_endpoint_name
  cdn_frontdoor_profile_id = azurerm_cdn_frontdoor_profile.main.id
}

# Create Origin Group
resource "azurerm_cdn_frontdoor_origin_group" "main" {
  name                     = var.backend_pool_name
  cdn_frontdoor_profile_id = azurerm_cdn_frontdoor_profile.main.id

  health_probe {
    interval_in_seconds = 100
    path                = "/"
    protocol            = "Https"
    request_type        = "HEAD"
  }

  load_balancing {
    additional_latency_in_milliseconds = 0
    sample_size                        = 4
    successful_samples_required        = 3
  }
}

# Create Origin (pointing to Storage Account static website)
resource "azurerm_cdn_frontdoor_origin" "main" {
  name                           = var.origin_name
  cdn_frontdoor_origin_group_id = azurerm_cdn_frontdoor_origin_group.main.id
  enabled                       = true
  host_name                     = var.backend_hostname
  http_port                     = 80
  https_port                    = 443
  origin_host_header            = var.backend_hostname
  priority                      = 1
  weight                        = 1000

  certificate_name_check_enabled = true
}

# Create Routing Rule
resource "azurerm_cdn_frontdoor_route" "main" {
  name                          = var.routing_rule_name
  cdn_frontdoor_endpoint_id     = azurerm_cdn_frontdoor_endpoint.main.id
  cdn_frontdoor_origin_group_id = azurerm_cdn_frontdoor_origin_group.main.id
  cdn_frontdoor_origin_ids      = [azurerm_cdn_frontdoor_origin.main.id]

  supported_protocols    = ["Http", "Https"]
  patterns_to_match      = ["/*"]
  forwarding_protocol    = "HttpsOnly"
  link_to_default_domain = true
  https_redirect_enabled = true
}
