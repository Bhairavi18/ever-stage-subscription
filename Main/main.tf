module "resource_group" {
  source   = "../modules/Resource_Group"
  name     = var.rg_name
  location = var.location
  # tags     = var.tags
}

module "virtual_network" {
  source              = "../modules/Virtual_Network"
  vnet_name           = var.vnet_name
  address_space       = var.address_space
  resource_group_name = module.resource_group.rg_name
  location            = module.resource_group.rg_location
}

module "subnet" {
  source              = "../modules/Subnet"
  subnet_name         = var.subnet_name
  resource_group_name = module.resource_group.rg_name
  vnet_name           = module.virtual_network.name     
  address_prefixes    = var.subnet_address_prefixes
}

# Container App Infrastructure Subnet
module "container_app_subnet" {
  source              = "../modules/Subnet"
  subnet_name         = var.subnet_name_container_app
  resource_group_name = module.resource_group.rg_name
  vnet_name           = module.virtual_network.name     
  address_prefixes    = var.subnet_address_prefixes_container_app
}

# # Container App Private Endpoints Subnet
module "container_app_private_endpoints_subnet" {
  source              = "../modules/Subnet"
  subnet_name         = var.subnet_container_private_endpoints
  resource_group_name = module.resource_group.rg_name
  vnet_name           = module.virtual_network.name     
  address_prefixes    = var.subnet_address_prefixes_container_private_endpoints
}

module "subnet_bastion" {
  source              = "../modules/Subnet"
  subnet_name         = var.subnet_bastion  
  resource_group_name = module.resource_group.rg_name
  vnet_name           = module.virtual_network.name
  address_prefixes    = var.subnet_bastion_address_prefixes
}

module "subnet_redis_private_endpoint" {
  source              = "../modules/Subnet"
  subnet_name         = var.subnet_redis_private_endpoint  
  resource_group_name = module.resource_group.rg_name
  vnet_name           = module.virtual_network.name
  address_prefixes    = var.subnet_address_prefixes_redis_private_endpoint
}

module "subnet_name_agw" {
  source              = "../modules/Subnet"
  subnet_name         = var.subnet_name_agw
  resource_group_name = module.resource_group.rg_name
  vnet_name           = module.virtual_network.name     
  address_prefixes    = var.subnet_address_prefixes_agw
}

module "subnet_name_pgsql" {
  source              = "../modules/Subnet"
  subnet_name         = var.subnet_name_pgsql
  resource_group_name = module.resource_group.rg_name
  vnet_name           = module.virtual_network.name     
  address_prefixes    = var.subnet_address_prefixes_pgsql

  delegation_enabled           = true
  delegation_name              = "postgresql-delegation"
  service_delegation_name      = "Microsoft.DBforPostgreSQL/flexibleServers"
  service_delegation_actions   = ["Microsoft.Network/virtualNetworks/subnets/join/action"]
}

module "subnet_name_vpn_gateway" {
  source              = "../modules/Subnet"
  subnet_name         = var.subnet_name_vpn_gateway
  resource_group_name = module.resource_group.rg_name
  vnet_name           = module.virtual_network.name     
  address_prefixes    = var.subnet_address_prefixes_vpn_gateway
}

# Function App Outbound Subnet (for VNET Integration)
resource "azurerm_subnet" "function_app_outbound" {
  name                 = var.function_app_outbound_subnet_name
  resource_group_name  = module.resource_group.rg_name
  virtual_network_name = module.virtual_network.name
  address_prefixes     = [var.function_app_outbound_subnet_address_prefix]
  private_endpoint_network_policies = var.private_endpoint_network_policies

  delegation {
    name = "function-app-delegation"

    service_delegation {
      name    = "Microsoft.Web/serverFarms"
      actions = ["Microsoft.Network/virtualNetworks/subnets/action"]
    }
  }
}

# # Function App Private Endpoint Subnet
resource "azurerm_subnet" "function_subnet" {
  name                 = var.function_subnet_name
  resource_group_name  = module.resource_group.rg_name
  virtual_network_name = module.virtual_network.name
  address_prefixes     = var.function_app_subnet_address_prefix
  private_endpoint_network_policies = "Enabled"
  
  # No delegation needed for private endpoint subnet
}
  



module "nic_with_public_ip" {
  source              = "../modules/Network_Interface_with_PublicIP"
  name                = var.nic_name_with_pip
  location            = module.resource_group.rg_location
  rg_name             = module.resource_group.rg_name
  subnet_id           = module.subnet.id
  public_ip_address_id = module.public_ip.public_ip_id
  tags                = var.tags
}

module "nic_without_public_ip" {
  source              = "../modules/Network_Interface"
  name                = var.nic_name
  location            = module.resource_group.rg_location
  rg_name             = module.resource_group.rg_name
  subnet_id           = module.subnet.id
  private_ip_address  = var.private_ip_address
  tags                = var.tags
}

module "public_ip" {
  source            = "../modules/Public_IP"
  name              = var.public_ip_name
  location          = module.resource_group.rg_location
  rg_name           = module.resource_group.rg_name
  allocation_method = var.allocation_method
  tags              = var.tags
}

module "public_ip_agw" {
  source            = "../modules/Public_IP"
  name              = var.public_ip_name_agw
  location          = module.resource_group.rg_location
  rg_name           = module.resource_group.rg_name
  allocation_method = var.allocation_method
  tags              = var.tags
}

module "vpn_public_ip" {
  source            = "../modules/Public_IP"
  name              = var.public_ip_name_vpn
  location          = module.resource_group.rg_location
  rg_name           = module.resource_group.rg_name
  allocation_method = var.allocation_method
  tags              = var.tags
}


module "bastion_public_ip" {
  source              = "../modules/Public_IP"
  name                = "${var.bastion_name}-pip"
  location            = module.resource_group.rg_location
  rg_name           = module.resource_group.rg_name
  allocation_method   = "Static"
  tags              = var.tags
}

module "bastion_host" {
  source = "../modules/bastion"
  count  = local.deploy_bastion ? 1 : 0
  resource_group_name     = module.resource_group.rg_name
  location               = module.resource_group.rg_location
  bastion_name           = var.bastion_name
  subnet_id              = module.subnet_bastion.id
  public_ip_id           = module.bastion_public_ip.public_ip_id
  sku                    = var.bastion_sku
  scale_units            = var.bastion_scale_units
  copy_paste_enabled     = var.bastion_copy_paste_enabled
  file_copy_enabled      = var.bastion_file_copy_enabled
  ip_connect_enabled     = var.bastion_ip_connect_enabled
  shareable_link_enabled = var.bastion_shareable_link_enabled
  tunneling_enabled      = var.bastion_tunneling_enabled
}

module "vm_nsg" {
  source            = "../modules/Network_security_Group"
  name              = var.nsg_name
  location          = module.resource_group.rg_location
  rg_name           = module.resource_group.rg_name
  tags              = var.tags
}

module "nsg_association_with_public_ip" {
  source                    = "../modules/NSG_AssociationToNic"
  network_interface_id      = module.nic_with_public_ip.nic_id
  network_security_group_id = module.vm_nsg.nsg_id
}

module "nsg_association_without_public_ip" {
  source                    = "../modules/NSG_AssociationToNic"
  network_interface_id      = module.nic_without_public_ip.nic_id
  network_security_group_id = module.vm_nsg.nsg_id
}

module "nsg_rule_ssh" {
  source                      = "../modules/NSG_Rule"
  nsg_rule_rg_name           = module.resource_group.rg_name
  nsg_name                   = module.vm_nsg.nsg_name
  nsgrule-name               = "AllowSSH"
  nsgrule-priority           = 100
  nsgrule-direction          = "Inbound"
  nsgrule-access             = "Allow"
  nsgrule-protocol           = "Tcp"
  nsgrule-source-port-range  = "*"
  nsgrule-destination-port-range = "22"
  nsgrule-source-address-prefix = "*"
  nsgrule-destination-address-prefix = "*"
}

module "nsg_rule_http" {
  source                      = "../modules/NSG_Rule"
  nsg_rule_rg_name           = module.resource_group.rg_name
  nsg_name                   = module.vm_nsg.nsg_name
  nsgrule-name               = "AllowHTTP"
  nsgrule-priority           = 101
  nsgrule-direction          = "Inbound"
  nsgrule-access             = "Allow"
  nsgrule-protocol           = "Tcp"
  nsgrule-source-port-range  = "*"
  nsgrule-destination-port-range = "80"
  nsgrule-source-address-prefix = "*"
  nsgrule-destination-address-prefix = "*"
}

data "azuread_user" "users" {
  for_each = toset(var.entra_user_emails)

  user_principal_name = each.value
}

# # Single Entra ID module for both VM and PostgreSQL
module "entra_id_all" {
  source = "../modules/entra_id_access"

#   # VM Configuration
  virtual_machine_id = module.linux_vm[0].vm_id
  enable_vm_access   = var.enable_entra_id_login  

#   # PostgreSQL Configuration
  postgresql_server_id     = module.postgresql_flexible_server[0].id
  enable_postgresql_access = true

#   # Group Names
  vm_admin_group_name = "VM-Admins-${var.vm_name}"
  vm_user_group_name  = "VM-Users-${var.vm_name}"
  postgresql_admin_group_name = "PostgreSQL-Admins-${var.pg_server_name}"
  postgresql_reader_group_name = "PostgreSQL-Readers-${var.pg_server_name}"

#   # User Management - Convert emails to Object IDs
  vm_admin_users = [
    for user in var.admin_users : data.azuread_user.users[user].object_id
  ]
  
  vm_user_users = [
    for user in var.regular_users : data.azuread_user.users[user].object_id
  ]

  postgresql_admin_users = [
    for user in var.postgresql_admin_users : data.azuread_user.users[user].object_id
  ]
  
  postgresql_reader_users = [
    for user in var.postgresql_reader_users : data.azuread_user.users[user].object_id
  ]

#   # Group Owners
  group_owners = [
  for user in var.group_owners : data.azuread_user.users[user].object_id
]

  tags = var.tags
}

module "central_dns_zone" {
  source = "../modules/private-dns-zone"

  resource_group_name    = module.resource_group.rg_name
  dns_zone_name          = var.central_dns_zone_name
  virtual_network_id     = module.virtual_network.vnet_id
  virtual_network_name   = module.virtual_network.name
  # tags                   = var.common_tags
}

module "linux_vm" {
  source = "../modules/Virtual_Machine_Linux"
  count = local.deploy_VM ? 1 : 0
  name                = var.vm_name
  computer_name       = var.vm_computer_name
  rg_name             = module.resource_group.rg_name
  location            = module.resource_group.rg_location
  vm_size             = var.vm_size
  admin_username      = var.vm_admin_username
  admin_password      = var.vm_admin_password
  disable_password_authentication = var.vm_disable_password_auth
  network_interface_ids = module.nic_with_public_ip.nic_id
  patch_mode          = var.vm_patch_mode
  zone                = var.vm_zone
  secure_boot_enabled = var.vm_secure_boot
  vtpm_enabled        = var.vm_vtpm_enabled
  os_publisher        = var.vm_os_publisher
  os_offer            = var.vm_os_offer
  os_sku              = var.vm_os_sku
  osdisk_size         = var.vm_os_disk_size
  os_storage_account_type = var.vm_os_storage_type
  osdisk_name         = var.vm_os_disk_name
  os_caching          = var.vm_os_caching
  enable_entra_id_login = var.enable_entra_id_login
  tags                = var.tags
}

module "log_analytics" {
  count  = local.deploy_log_analytics ? 1 : 0
  source              = "../modules/log_analytics"
  name                = var.log_analytics_name
  location            = module.resource_group.rg_location
  resource_group_name = module.resource_group.rg_name
}


module "container_app" {
  source = "../modules/container-app"
  count  = local.deploy_container_apps ? 1 : 0
  environment_name            = var.environment_name
  location                    = module.resource_group.rg_location  
  resource_group_name         = module.resource_group.rg_name     
  log_analytics_workspace_id  = module.log_analytics[0].id 
  container_app_name          = var.container_app_name
  container_image             = var.container_image
  container_name = var.container_name
  # tags                        = var.tags
  vnet = module.virtual_network.vnet_id
  infrastructure_subnet_id   = module.container_app_subnet.id

}

# # # data "azurerm_private_dns_zone" "container_apps" {
# # #   name                = "private.azurecontainerapps.io"
# # #   resource_group_name = module.resource_group.rg_name
# # # }
# # # Container App Private Endpoint - UPDATED
module "container_app_private_endpoint" {
  source = "../modules/private-endpoint"
  count  = local.deploy_container_apps_pe ? 1 : 0
  resource_group_name              = module.resource_group.rg_name
  location                         = module.resource_group.rg_location
  private_endpoint_name            = "pe-${var.container_app_name}"
  subnet_id                        = module.container_app_private_endpoints_subnet.id
  target_resource_id               = module.container_app[0].container_app_id
  private_service_connection_name  = "psc-${var.container_app_name}"
  subresource_names                = ["sites"]
  private_dns_zone_id             = module.central_dns_zone.private_dns_zone_id
}

module "container_registry" {
  source = "../modules/acr"  
  count  = local.deploy_container_registry ? 1 : 0
  acrname   = var.acr_name
  rgname    = module.resource_group.rg_name
  location  = module.resource_group.rg_location 
  acrsku    = var.acr_sku
  tags      = var.tags
}

  module "acr_private_endpoint" {
  source = "../modules/private-endpoint"
  count  = local.deploy_container_registry_pe ? 1 : 0
  resource_group_name              = module.resource_group.rg_name
  location                         = module.resource_group.rg_location
  private_endpoint_name            = "pe-${var.acr_name}"
  subnet_id                        = module.container_app_private_endpoints_subnet.id
  target_resource_id               = module.container_registry[0].acr_id
  private_service_connection_name  = "psc-${var.acr_name}"
  subresource_names                = ["registry"]
  private_dns_zone_id             = module.central_dns_zone.private_dns_zone_id
}

module "application_gateway" {
  source = "../modules/application-gateway" # Adjust path as needed
  count  = local.deploy_app_gateway ? 1 : 0
  resource_group_name = module.resource_group.rg_name
  location            = module.resource_group.rg_location 
  agw_name            = var.agw_name
  subnet_id           = module.subnet_name_agw.id
  public_ip_id        = module.public_ip_agw.public_ip_id
  waf_policy_id       = var.waf_policy_id
  # managed_identity_id = var.agw.id

  sku = {
    name     = var.sku
    tier     = var.sku_tier
    capacity = var.sku_capacity
  }

  autoscale_configuration = var.enable_autoscaling ? {
    min_capacity = var.autoscale_min_capacity
    max_capacity = var.autoscale_max_capacity
  } : null

  listeners = var.listeners
  backend_pools = var.backend_pools
  backend_http_settings = var.backend_http_settings
  health_probes = var.health_probes
  routing_rules = var.routing_rules
  # key_vault_certificate = var.key_vault_certificate
}

# Redis Cache with VNet Integration
module "redis_cache" {
  source = "../modules/Cache_for_Redis"
  count  = local.deploy_redis ? 1 : 0
  redis_name          = var.redis_name
  rg_name             = module.resource_group.rg_name
  location            = module.resource_group.rg_location 
  redis_sku_name      = var.redis_sku_name # Required for VNet/Private Endpoint
  redis_capacity      = var.redis_capacity
  family              = var.family        # Premium family
  minimum_tls_version = var.minimum_tls_version
  # subnet_id           = module.subnet_redis.id  # Redis dedicated subnet
  # private_static_ip_address = module.redis_private_endpoint.id   # Static IP in Redis subnet
}

# Redis Private Endpoint - UPDATED
module "redis_private_endpoint" {
  source = "../modules/private-endpoint"
  count  = local.deploy_redis_pe ? 1 : 0
  resource_group_name              = module.resource_group.rg_name
  location                         = module.resource_group.rg_location
  private_endpoint_name            = "pe-${var.redis_name}"
  subnet_id                        = module.subnet_redis_private_endpoint.id
  target_resource_id               = module.redis_cache[0].id
  private_service_connection_name  = "psc-${var.redis_name}"
  subresource_names                = ["redisCache"]
  private_dns_zone_id             = module.central_dns_zone.private_dns_zone_id
}

//key vault
module "key_vault" {
  source = "../modules/key-vault"
  count  = local.deploy_key_vault ? 1 : 0
  resource_group_name           = module.resource_group.rg_name
  location                      = module.resource_group.rg_location 
  key_vault_name                = var.key_vault_name
# owner_users                   = var.owner_users
# certificate_name              = var.certificate_name
# certificate_common_name       = var.certificate_common_name
# certificate_san_dns_names     = var.certificate_san_dns_names
# application_gateway_principal_id = var.existing_appgw_principal_id 
}

# # # //Azure PostgreSQL for flexible servers 
data "azurerm_client_config" "current" {}

data "azuread_user" "aad_admin" {
  user_principal_name = var.aad_admin_principal_name
}

data "azuread_user" "lithesh_admin" {
  user_principal_name = var.aad_admin_principal_name_lithesh
}

module "postgresql_flexible_server" {
  source = "../modules/PostgreSQL_Flexible_Server_Vnet_Integration"  
  count  = local.deploy_postgres_sql ? 1 : 0
  name              = var.pg_server_name
  rg_name           = module.resource_group.rg_name
  location          = module.resource_group.rg_location 
  storage_mb        = var.pg_storage_mb
  storage_tier      = var.pg_storage_tier
  administrator_login      = var.pg_admin_login
  administrator_password   = var.pg_admin_password
  sku_name          = var.pg_sku_name
  pg_version = "16"
  delegated_subnet_id = module.subnet_name_pgsql.id

#   # Private DNS Zone Configuration
  private_dns_zone_name = "${var.pg_server_name}.private.postgres.database.azure.com"
  private_dns_zone_rg_name = module.resource_group.rg_name
  private_dns_zone_virtual_network_link = "${var.pg_server_name}-vnet-link"
  private_dns_zone_virtual_network_link_virtual_network_id = module.virtual_network.vnet_id

 aad_admins = [
    {
      tenant_id      = data.azurerm_client_config.current.tenant_id
      object_id      = data.azuread_user.aad_admin.object_id
      principal_name = var.aad_admin_principal_name
      principal_type = "User"
    },
    {
      tenant_id      = data.azurerm_client_config.current.tenant_id
      object_id      = data.azuread_user.lithesh_admin.object_id
      principal_name = var.aad_admin_principal_name_lithesh
      principal_type = "User"
    }
  ]
  tags = var.tags
}


module "recovery_services_vault" {
  source = "../modules/Recovery_Services_Vault"
  count  = local.deploy_recovery_Service_vault ? 1 : 0
  name                          = var.recovery_vault_name
  location                      = module.resource_group.rg_location
  rg_name                       = module.resource_group.rg_name
  sku                           = var.recovery_vault_sku
  soft_delete_enabled           = var.recovery_vault_soft_delete_enabled
  public_network_access_enabled = var.recovery_vault_public_network_access_enabled
  storage_mode_type             = var.recovery_vault_storage_mode_type
  # cross_region_restore_enabled  = var.recovery_vault_cross_region_restore_enabled
  # tags                          = var.tags
}

module "vpn_gateway" {
  source = "../modules/vpn-gateway"
  count  = local.deploy_vpn_gateway ? 1 : 0
  name                = var.vpn_gateway_name
  location            = module.resource_group.rg_location
  resource_group_name = module.resource_group.rg_name
  vnet_name           = module.virtual_network.name
  gateway_subnet_id   = module.subnet_name_vpn_gateway.id
  public_ip_name      = var.public_ip_name_vpn
  public_ip_address_id = module.vpn_public_ip.public_ip_id 
  # tags                = var.tags
}

# # # storage account Module
module "storage_account" {
  source = "../modules/storage-account"
  count  = local.deploy_storage_account ? 1 : 0
  storage_account_name = var.storage_account_name
  resource_group_name  = module.resource_group.rg_name
  location             = module.resource_group.rg_location
  # static_website_index_document = "index.html"
  # static_website_error_document = "404.html"
}

# Front Door Module
module "front_door" {
  source = "../modules/front-door"
  count  = local.deploy_front_door ? 1 : 0
  front_door_name          = var.front_door_name
  resource_group_name      = module.resource_group.rg_name
  sku                      = var.front_door_sku
  frontend_endpoint_name   = var.frontend_endpoint_name
  backend_pool_name        = var.backend_pool_name
  routing_rule_name        = var.routing_rule_name
  origin_name              = var.origin_name
  backend_hostname  = module.storage_account[0].primary_web_host  
  environment              = var.environment
}

module "application_insights" {
  source = "../modules/application-insights"
  count  = local.deploy_application_insights ? 1 : 0
  resource_group_name       = module.resource_group.rg_name
  location                  = module.resource_group.rg_location
  application_insights_name = var.application_insights_name
  application_type          = var.application_insights_type
  workspace_id  = module.log_analytics[0].id
}

module "function_storage" {
  source = "../modules/storage-account"

  storage_account_name          = var.function_storage_account_name
  resource_group_name           = module.resource_group.rg_name
  location                      = module.resource_group.rg_location
  account_tier                  = var.storage_account_tier
  account_replication_type      = var.storage_account_replication_type
  # Disable static website for function app storage
  # static_website_index_document = null
  # static_website_error_document = null

  # tags = var.common_tags
}

//function app plan
module "function_app_plan" {
  source = "../modules/function-app-flex-plan"
  count  = local.deploy_function_app_plan ? 1 : 0
  resource_group_name = module.resource_group.rg_name
  location            = module.resource_group.rg_location
  plan_name           = var.function_app_plan_name
  os_type             = var.function_app_os_type
  sku_name            = var.function_app_sku_name
}

# # Function App (No VNET integration)
module "function_app" {
  source = "../modules/function-app"
  count  = local.deploy_function_app ? 1 : 0
  resource_group_name     = module.resource_group.rg_name
  location                = module.resource_group.rg_location
  function_app_name       = var.function_app_name
  service_plan_id         = module.function_app_plan[0].plan_id
  storage_account_name    = module.function_storage.storage_account_name
  storage_account_access_key = module.function_storage.primary_access_key
  storage_account_connection_string = "DefaultEndpointsProtocol=https;AccountName=${module.function_storage.storage_account_name};AccountKey=${module.function_storage.primary_access_key}"
  application_insights_connection_string = module.application_insights[0].connection_string
  application_insights_instrumentation_key = module.application_insights[0].instrumentation_key
  python_version          = var.function_app_python_version
  always_on               = var.function_app_always_on
  app_settings            = var.function_app_settings
  public_network_access_enabled = var.function_app_public_network_access_enabled

    #OUTBOUND VNET INTEGRATION
  vnet_integration_enabled     = true
  vnet_route_all_enabled       = true
  vnet_integration_subnet_id   = azurerm_subnet.function_app_outbound.id
}

# Private Endpoint for Function App (Inbound VNET Integration)
module "function_app_private_endpoint" {
  source = "../modules/private-endpoint"
  count  = local.deploy_function_app_pe ? 1 : 0
  resource_group_name               = module.resource_group.rg_name
  location                          = module.resource_group.rg_location
  private_endpoint_name             = var.function_app_private_endpoint_name
  subnet_id                         =  azurerm_subnet.function_subnet.id
  target_resource_id                = module.function_app[0].function_app_id
  private_service_connection_name   = var.function_app_private_service_connection_name
  subresource_names                 = ["sites"]
  private_dns_zone_id             = module.central_dns_zone.private_dns_zone_id
}
