resource "azurerm_container_app_environment" "con-env-app" {
  name                       = var.environment_name
  location                   = var.location
  resource_group_name        = var.resource_group_name
  log_analytics_workspace_id = var.log_analytics_workspace_id

  # VNet Integration
  infrastructure_subnet_id = var.infrastructure_subnet_id
  internal_load_balancer_enabled = true 

  # tags = var.tags
}

resource "azurerm_container_app" "con-app" {
  name                         = var.container_app_name
  container_app_environment_id = azurerm_container_app_environment.con-env-app.id
  resource_group_name          = var.resource_group_name
  revision_mode                = var.revision_mode

  identity {
    type = var.identity_type
    identity_ids = var.identity_type == "UserAssigned" ? var.user_assigned_identity_ids : null
  }

  template {
    revision_suffix = var.revision_suffix

    container {
      name   = var.container_name
      image  = var.container_image
      cpu    = var.container_cpu
      memory = var.container_memory
    }
    
#       dynamic "env" {
#         for_each = var.environment_variables
#         content {
#           name  = env.key
#           value = env.value
#         }
#       }
#     }

#     min_replicas = var.scale_min_replicas
#     max_replicas = var.scale_max_replicas
#   }
  }

  ingress {
    external_enabled = var.ingress_external_enabled
    target_port      = var.ingress_target_port
    # allow_insecure   = var.ingress_allow_insecure
    traffic_weight {
      percentage = 100
      latest_revision = true
    }
  }
}

#   dynamic "secret" {
#     for_each = var.secrets
#     content {
#       name  = secret.value.name
#       value = secret.value.value
#     }
#   }

#   tags = var.tags


# resource "azurerm_container_app_environment_dapr_component" "dapr" {
#   count                        = var.create_dapr_component ? 1 : 0
#   name                         = var.dapr_component_name
#   container_app_environment_id = azurerm_container_app_environment.this.id
#   component_type               = var.dapr_component_type
#   version                      = var.dapr_component_version

#   metadata = var.dapr_metadata
#   secret   = var.dapr_secrets
# }

# Private DNS Zone for internal Container Apps
resource "azurerm_private_dns_zone" "container_apps" {
  name                = "private.azurecontainerapps.io"
  resource_group_name = var.resource_group_name
}

# Link Private DNS Zone to your VNet
resource "azurerm_private_dns_zone_virtual_network_link" "container_apps" {
  name                  = "container-apps-link"
  resource_group_name   = var.resource_group_name
  private_dns_zone_name = azurerm_private_dns_zone.container_apps.name
  virtual_network_id = var.vnet
}