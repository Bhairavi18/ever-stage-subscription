variable "location" {
  description = "This is resource deployment location (Azure region)"
  type        = string
}

variable "rg_name" {
  description = "Resource Group name"
  type        = string
}

variable "vnet_name" {
  description = "Virtual network name"
  type        = string
}

variable "address_space" {
  description = "The address space for the virtual network"
  type        = list(string)
}

variable "subnet_name" {
  description = "Subnet name"
  type        = string
}

variable "subnet_address_prefixes" {
  description = "Address prefixes for the subnet"
  type        = list(string)
}

variable "nic_name" {
  type        = string
  description = "Name of the network interface without public IP"
}

variable "nic_name_with_pip" {
  type        = string
  description = "Name of the network interface with public IP"
}

variable "private_ip_address" {
  type        = string
  description = "Static private IP address for the NIC"
}

variable "nsg_name" {
  type        = string
  description = "Network security group"
}
variable "tags" {
  type        = map(string)
  description = "Tags for resources"
  default     = {}
}

variable "public_ip_name" {
  type        = string
  description = "Name of the public IP address"
}

variable "allocation_method" {
  type        = string
  description = "Allocation method for public IP (Static or Dynamic)"
  default     = "Static"
}

//entra access
variable "vm_admin_user_object_ids" {
  type        = list(string)
  description = "Object IDs of users to add to VM Admins group"
  default     = []
}

variable "vm_user_object_ids" {
  type        = list(string)
  description = "Object IDs of users to add to VM Users group"
  default     = []
}

variable "group_owner_object_ids" {
  type        = list(string)
  description = "Object IDs of users who will own the groups"
  default     = []
}

variable "entra_user_emails" {
  type        = list(string)
  description = "List of all user emails needed for group membership"
  default     = []
}

variable "admin_users" {
  type        = list(string)
  description = "List of user emails to add as VM admins"
  default     = []
}

variable "regular_users" {
  type        = list(string)
  description = "List of user emails to add as VM users"
  default     = []
}

//vm
variable "vm_name" {
  description = "VM name"
  type        = string

}

variable "vm_computer_name" {
  type        = string
  description = "Computer name of the VM"
}

variable "vm_size" {
  description = "VM size"
  type        = string
}

variable "vm_admin_username" {
  description = "VM admin username"
  type        = string
}

variable "vm_admin_password" {
  description = "VM admin password"
  type        = string
  sensitive   = true
}
variable "vm_disable_password_auth" {
  type        = bool
  description = "Disable password authentication"
  default     = false
}

variable "vm_patch_mode" {
  type        = string
  description = "Patch mode for VM"
  default     = "Manual"
}

variable "vm_zone" {
  type        = string
  description = "Availability zone for VM"
  default     = "1"
}

variable "vm_secure_boot" {
  type        = bool
  description = "Enable secure boot"
  default     = false
}

variable "vm_vtpm_enabled" {
  type        = bool
  description = "Enable vTPM"
  default     = false
}

variable "vm_os_publisher" {
  type        = string
  description = "OS image publisher"
  default     = "Canonical"
}

variable "vm_os_offer" {
  type        = string
  description = "OS image offer"
  default     = "UbuntuServer"
}

variable "vm_os_sku" {
  type        = string
  description = "OS image SKU"
  default     = "18.04-LTS"
}

variable "vm_os_disk_size" {
  type        = number
  description = "OS disk size in GB"
  default     = 30
}

variable "vm_os_storage_type" {
  type        = string
  description = "OS disk storage type"
  default     = "Standard_LRS"
}

variable "vm_os_disk_name" {
  type        = string
  description = "OS disk name"
}

variable "vm_os_caching" {
  type        = string
  description = "OS disk caching"
  default     = "ReadWrite"
}

variable "enable_entra_id_login" {
  type        = bool
  description = "Enable Azure AD (Entra ID) login"
  default     = true
}


# variable "tags" {
#   type        = map(string)
#   description = "Tags to apply to resources"
#   default     = {}
# }
# variable "github_runner_token" {
#   description = "GitHub Actions runner registration token"
#   type        = string
#   sensitive   = true
# }
variable "log_analytics_name" {
  description = "Name of Log Analytics workspace"
  type        = string
}

variable "environment_name" {
  type        = string
  description = "Name of the Container App Environment"
}

variable "container_app_name" {
  type        = string
  description = "Name of the Container App"
}

variable "container_image" {
  type        = string
  description = "Container image to deploy"
}

variable "container_name" {
  type        = string
  description = "Name of the container within the app"
}

variable "subnet_name_container_app" {
  description = "Subnet name"
  type        = string
}

variable "subnet_address_prefixes_container_app" {
  description = "Address prefixes for the subnet"
  type        = list(string)
}

variable "subnet_container_private_endpoints" {
  description = "Subnet name"
  type        = string
}

variable "subnet_address_prefixes_container_private_endpoints" {
  description = "Address prefixes for the subnet"
  type        = list(string)
}
# variable "tags" {
#   type        = map(string)
#   description = "Tags to apply to resources"
#   default     = {}
# }

variable "acr_name" {
  type        = string
  description = "The name of the Azure Container Registry"
  default     = "everstageacr"
}

variable "acr_sku" {
  type        = string
  description = "The SKU for Azure Container Registry (Basic, Standard, Premium)"
  default     = "Basic"
}



//applictaion gateway
variable "agw_name" {
  description = "Name of the Application Gateway"
  type        = string
  default     = "everstage-app-gateway"
}


variable "sku" {
  description = "SKU name for Application Gateway"
  type        = string
  default     = "WAF_v2"
}

variable "sku_tier" {
  description = "SKU tier for Application Gateway"
  type        = string
  default     = "WAF_v2"
}

variable "sku_capacity" {
  description = "SKU capacity for Application Gateway"
  type        = number
  default     = 2
}

variable "enable_autoscaling" {
  description = "Enable autoscaling for Application Gateway"
  type        = bool
  default     = true
}


variable "autoscale_min_capacity" {
  description = "Minimum capacity for autoscaling"
  type        = number
  default     = 2
}

variable "autoscale_max_capacity" {
  description = "Maximum capacity for autoscaling"
  type        = number
  default     = 10
}

variable "waf_policy_id" {
  description = "ID of the WAF policy"
  type        = string
  default     = null
}

variable "public_ip_name_agw" {
  description = "Name of the Public IP"
  type        = string
  default     = "everstage-agw-public-ip"  # Change to something unique
}

variable "subnet_name_agw" {
  description = "Subnet name"
  type        = string
}

variable "subnet_address_prefixes_agw" {
  description = "Address prefixes for the subnet"
  type        = list(string)
}


# Application Gateway Configuration
variable "listeners" {
  description = "HTTP listeners configuration"
  type = list(object({
    name                 = string
    frontend_port_name   = string
    port                 = number
    protocol             = string
    host_name            = string
    # ssl_certificate_name = string
  }))
  default = [
    {
      name                 = "http-listener"
      frontend_port_name   = "http-port"
      port                 = 80
      protocol             = "Http"
      host_name            = null
      # ssl_certificate_name = null
    },
    # {
    #   name                 = "https-listener"
    #   frontend_port_name   = "https-port"
    #   port                 = 443
    #   protocol             = "Https"
    #   host_name            = "example.com"
    #   ssl_certificate_name = "ssl-cert"
    # }
  ]
}

variable "backend_pools" {
  description = "Backend address pools configuration"
  type = list(object({
    name         = string
    fqdns        = list(string)
    ip_addresses = list(string)
  }))
  default = [
    {
      name         = "backend-pool"
      fqdns        = ["backend.example.com"]
      ip_addresses = ["10.0.2.4", "10.0.2.5"]
    }
  ]
}

variable "backend_http_settings" {
  description = "Backend HTTP settings configuration"
  type = list(object({
    name                        = string
    cookie_based_affinity       = string
    port                        = number
    protocol                    = string
    request_timeout             = number
    probe_name                  = string
    connection_draining_enabled = bool
    connection_draining_timeout = number
  }))
  default = [
    {
      name                        = "http-settings"
      cookie_based_affinity       = "Disabled"
      port                        = 80
      protocol                    = "Http"
      request_timeout             = 30
      probe_name                  = "health-probe"
      connection_draining_enabled = true
      connection_draining_timeout = 300
    }
  ]
}

variable "health_probes" {
  description = "Health probes configuration"
  type = list(object({
    name                = string
    protocol            = string
    host                = string
    path                = string
    interval            = number
    timeout             = number
    unhealthy_threshold = number
    match_status_codes  = list(string)
  }))
  default = [
    {
      name                = "health-probe"
      protocol            = "Http"
      host                = "localhost"
      path                = "/"
      interval            = 30
      timeout             = 30
      unhealthy_threshold = 3
      match_status_codes  = ["200-399"]
    }
  ]
}

variable "routing_rules" {
  description = "Request routing rules configuration"
  type = list(object({
    name                       = string
    rule_type                  = string
    http_listener_name         = string
    backend_address_pool_name  = string
    backend_http_settings_name = string
    priority                   = number
  }))
  default = [
    {
      name                       = "http-rule"
      rule_type                  = "Basic"
      http_listener_name         = "http-listener"
      backend_address_pool_name  = "backend-pool"
      backend_http_settings_name = "http-settings"
      priority                   = 100
    },
    # {
    #   name                       = "https-rule"
    #   rule_type                  = "Basic"
    #   http_listener_name         = "https-listener"
    #   backend_address_pool_name  = "backend-pool"
    #   backend_http_settings_name = "http-settings"
    #   priority                   = 200
    # }
  ]
}

# variable "key_vault_certificate" {
#   description = "Key Vault certificate configuration"
#   type = object({
#     name                = string
#     key_vault_secret_id = string
#   })
#   default = null
# }


//redis for cache

# variable "deploy_redis" { type = bool }
# variable "deploy_redis_pe" { type = bool }
 
variable "redis_name" {
  type        = string
  description = "The name of the Redis instance."
}

variable "redis_sku_name" {
  type        = string
  description = "The SKU of Redis to use. Possible values are Basic, Standard and Premium."
}

variable "redis_capacity" {
  type        = number
  description = "The size of the Redis cache to deploy. Valid values for a SKU family of C (Basic/Standard) are 0, 1, 2, 3, 4, 5, 6, and for P (Premium) family are 1, 2, 3, 4, 5."
}

variable "family" {
  type        = string
  description = "The SKU family/pricing group to use. Valid values are C (for Basic/Standard SKU family) and P (for Premium)"
}

variable "minimum_tls_version" {
  type        = string
  description = "The minimum TLS version. Possible values are 1.0, 1.1 and 1.2. Defaults to 1.0."
}

variable "subnet_redis_private_endpoint" {
  description = "Subnet name"
  type        = string
}

variable "subnet_address_prefixes_redis_private_endpoint" {
  description = "Address prefixes for the subnet"
  type        = list(string)
}
variable "enable_redis_private_endpoint" {
  description = "Enable private endpoint for Redis cache"
  type        = bool
  default     = true
}


//key vault
variable "key_vault_name" {
  description = "Name of the Key Vault"
  type        = string
}

# variable "application_gateway_principal_id" {
#   description = "Principal ID of the Application Gateway for access policy"
#   type        = string
# }

variable "owner_users" {
  description = "List of user principal names to assign Owner role"
  type        = list(string)
  default     = []
}

//PostgreSQL
variable "subnet_name_pgsql" {
  description = "Subnet name"
  type        = string
}

variable "subnet_address_prefixes_pgsql" {
  description = "Address prefixes for the subnet"
  type        = list(string)
}

variable "pg_server_name" {
  description = "The name of the PostgreSQL Flexible Server (must be globally unique)"
  type        = string
  default     = null
}

variable "pg_version" {
  description = "The version of PostgreSQL to use. Possible values are 11, 12, 13, 14, 15 and 16."
  type        = string
}

variable "pg_storage_mb" {
  description = "The max storage allowed for the PostgreSQL Flexible Server in MB."
  type        = number
  default     = 32768
}

variable "pg_storage_tier" {
  description = "The storage performance tier. Possible values are P4, P6, P10, P15, P20, P30, P40, P50, P60, P70 or P80."
  type        = string
  default     = "P4"
}

variable "pg_admin_login" {
  description = "The Administrator login for the PostgreSQL Flexible Server."
  type        = string
  default     = "psqladmin"
}

variable "pg_admin_password" {
  description = "The Password associated with the administrator_login."
  type        = string
  sensitive   = true
}

variable "pg_sku_name" {
  description = "The SKU Name for the PostgreSQL Flexible Server."
  type        = string
  default     = "GP_Standard_D2s_v3"
}

//entra id ppstgresql

variable "postgresql_admin_users" {
  type        = list(string)
  description = "List of user emails to add as PostgreSQL admins"
  default     = []
}

variable "postgresql_reader_users" {
  type        = list(string)
  description = "List of user emails to add as PostgreSQL readers"
  default     = []
}

variable "postgresql_group_owners" {
  type        = list(string)
  description = "List of user emails to be PostgreSQL group owners"
  default     = []
}

variable "group_owners" {
  type        = list(string)
  description = "List of user emails to be group owners"
  default     = []
}
# Recovery Services Vault Variables
variable "recovery_vault_name" {
  type        = string
  description = "Name of the Recovery Services Vault"
  default     = "vault-everstage-recovery"
}

variable "recovery_vault_sku" {
  type        = string
  description = "SKU for Recovery Services Vault. Possible values: Standard, RS0"
  default     = "Standard"
}

variable "recovery_vault_soft_delete_enabled" {
  type        = bool
  description = "Whether soft delete is enabled for the vault"
  default     = true
}

variable "recovery_vault_public_network_access_enabled" {
  type        = bool
  description = "Whether public network access is enabled for the vault"
  default     = true
}

variable "recovery_vault_storage_mode_type" {
  type        = string
  description = "Storage type for Recovery Services Vault. Possible values: GeoRedundant, LocallyRedundant, ZoneRedundant"
}

# variable "recovery_vault_cross_region_restore_enabled" {
#   type        = bool
#   description = "Whether cross region restore is enabled (only when storage_mode_type is GeoRedundant)"
# }

//VPN gateway
variable "subnet_address_prefixes_vpn_gateway" {
  description = "Address prefixes for the subnet"
  type        = list(string)
}

variable "subnet_name_vpn_gateway" {
  description = "Name of the VPN Gateway subnet"
  type        = string
  default     = "GatewaySubnet"  
}

variable "vpn_gateway_name" {
  description = "Name of the VPN Gateway"
  type        = string
  default     = "everstage-app-gateway"
}

variable "vpn_gateway_sku" {
  type        = string
  description = "SKU for VPN Gateway"
  default     = "VpnGw1"
}

variable "public_ip_name_vpn" {
  description = "Name of the VPN Gateway"
  type        = string
}

variable "aad_admin_principal_name" {
  type        = string
  description = "Principal name for AAD admin"
}

variable "aad_admin_principal_name_lithesh" {
  type        = string
  description = "Principal name for Lithesh AAD admin"
}

//bastion

variable "bastion_name" {
  description = "Name of the VPN Gateway"
  type        = string
  # default     = "everstage-app-gateway"
}

variable "subnet_bastion" {
  description = "Subnet name"
  type        = string
}

variable "subnet_bastion_address_prefixes" {
  description = "Address prefixes for the subnet"
  type        = list(string)
}

variable "bastion_sku" {
  description = "SKU of the bastion host"
  type        = string
  default     = "Standard"
}

variable "bastion_scale_units" {
  description = "Scale units for bastion host"
  type        = number
  default     = 2
}

variable "bastion_copy_paste_enabled" {
  description = "Enable copy paste feature"
  type        = bool
  default     = true
}

variable "bastion_file_copy_enabled" {
  description = "Enable file copy feature"
  type        = bool
  default     = true
}

variable "bastion_ip_connect_enabled" {
  description = "Enable IP connect feature"
  type        = bool
  default     = true
}

variable "bastion_shareable_link_enabled" {
  description = "Enable shareable link feature"
  type        = bool
  default     = true
}

variable "bastion_tunneling_enabled" {
  description = "Enable tunneling feature"
  type        = bool
  default     = true
}

//front-door
# Front Door Configuration
variable "front_door_name" {
  description = "Name of the Front Door instance"
  type        = string
}

variable "front_door_sku" {
  description = "SKU for Front Door"
  type        = string
  default     = "Standard"
}

variable "frontend_endpoint_name" {
  description = "Name of the frontend endpoint"
  type        = string
  default     = "frontend-endpoint"
}

variable "backend_pool_name" {
  description = "Bcakend pool name"
  type = string
}

variable "routing_rule_name" {
  description = "routing rule name"
  type = string
}

variable "origin_name" {
  description = "routing rule name"
  type = string
}

variable "environment" {
  description = "Environment name"
  type        = string
  default     = "dev"
}

# Common Tags
variable "common_tags" {
  description = "Common tags for all resources"
  type        = map(string)
  default = {
    Project     = "MyProject"
    ManagedBy   = "Terraform"
    Environment = "dev"
  }
}

//storage account
variable "storage_account_name" {
  description = "Name of the storage account"
  type        = string
}

variable "account_tier" {
  description = "Storage account tier"
  type        = string
  default     = "Standard"
}

variable "account_replication_type" {
  description = "Storage account replication type"
  type        = string
  default     = "LRS"
}

variable "static_website_index_document" {
  description = "Index document for static website"
  type        = string
  default     = "index.html"
}

variable "static_website_error_document" {
  description = "Error document for static website"
  type        = string
  default     = "404.html"
}

//function app plan
# Function App Plan
# Function App Plan
variable "function_app_plan_name" {
  description = "Name of the function app plan"
  type        = string
}

variable "function_app_os_type" {
  description = "OS type for function app"
  type        = string
  default     = "Linux"
}

variable "function_app_sku_name" {
  description = "SKU name for function app plan"
  type        = string
  default     = "EP1"
}

# Function App
variable "function_app_name" {
  description = "Name of the function app"
  type        = string
}

variable "function_app_python_version" {
  description = "Python version for function app"
  type        = string
  default     = "3.11"
}

variable "function_app_always_on" {
  description = "Always on setting for function app"
  type        = bool
  default     = true
}

variable "function_app_public_network_access_enabled" {
  description = "Enable or disable public network access for Function App"
  type        = bool
  default     = false  # Change to false since you're using private endpoint
}

variable "function_app_settings" {
  description = "Additional app settings for function app"
  type        = map(string)
  default     = {}
}

# Subnet Variables
variable "function_app_outbound_subnet_name" {
  description = "Name of the outbound subnet for function app VNET integration"
  type        = string
  default     = "snet-function-app-outbound"
}

variable "function_app_outbound_subnet_address_prefix" {
  description = "Address prefix for function app outbound subnet"
  type        = string
  default     = "10.0.30.0/28"  # Use available range
}

variable "function_subnet_name" {
  description = "function app subnet for private endpoint"
  type        = string
  default     = "snet-function-app-private-endpoint"
}

variable "function_app_subnet_address_prefix" {
  description = "Address prefixes for the function app private endpoint subnet"
  type        = list(string)
  default     = ["10.0.31.0/28"] 
}

variable "private_endpoint_network_policies" {
  type    = string
  default = "Enabled"
}

# Private Endpoint
variable "function_app_private_endpoint_name" {
  description = "Name of the private endpoint for function app"
  type        = string
  default     = "pe-function-app"
}

variable "function_app_private_service_connection_name" {
  description = "Name of the private service connection"
  type        = string
  default     = "psc-function-app"
}

# Storage
variable "function_storage_account_name" {
  description = "Name of the storage account for Function App"
  type        = string
}

variable "storage_account_tier" {
  description = "Storage account tier"
  type        = string
  default     = "Standard"
}

variable "storage_account_replication_type" {
  description = "Storage account replication type"
  type        = string
  default     = "LRS"
}

# Application Insights
variable "application_insights_name" {
  description = "Name of the application insights"
  type        = string
}

variable "application_insights_type" {
  description = "Type of application insights"
  type        = string
  default     = "web"
}

variable "application_insights_workspace_id" {
  description = "Workspace ID for Application Insights"
  type        = string
  default     = null
}


# Central DNS Configuration
variable "central_dns_zone_name" {
  description = "Central DNS zone name for all private endpoints"
  type        = string
  default     = "privatelink.centralindia.everstage.com"
}

variable "primary_region" {
  description = "Primary Azure region for resources"
  type        = string
  default     = "Central India"
}

# variable "public_ip_address_id" {
#   description = "Existing Public IP Address ID"
#   type        = string
# }

# In your variables.tf
variable "function_app_subnet_vnet" {
  description = "VNet for function app subnet"
  type        = string
  default     = null
}

variable "function_subnet_address_prefix" {
  description = "Address prefix for function app subnet"
  type        = string
  default     = "10.0.4.80/28"  # Updated to match new location
}