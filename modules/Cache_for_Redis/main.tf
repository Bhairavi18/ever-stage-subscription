# NOTE: the Name used for Redis needs to be globally unique
resource "azurerm_redis_cache" "redis_cache" {
  name                 = var.redis_name
  location             = var.location
  resource_group_name  = var.rg_name
  capacity             = var.redis_capacity
  family               = var.family
  sku_name             = var.redis_sku_name
  # non_ssl_port_enabled = var.non_ssl_port_enabled
  public_network_access_enabled = false
  minimum_tls_version  = var.minimum_tls_version
  dynamic "redis_configuration" {
    for_each = var.subnet_id != null ? [1] : []
    content {
      # Additional Redis config can go here
    }
  }

  # VNet/Subnet Integration
  subnet_id = var.subnet_id

  # Private endpoint requires Premium SKU
  private_static_ip_address = var.private_static_ip_address

  # tags = var.tags
}


