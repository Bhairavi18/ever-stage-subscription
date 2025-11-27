# ==================== #
#      BASIC CONFIG    #
# ==================== #
location = "Central India"
rg_name = "evstg-network-rg-qa-ci-01"
primary_region = "Central India"

# ==================== #
#     VNET & SUBNETS   #
# ==================== #
vnet_name = "evstg-vnet-qa-ci-01"
address_space = ["10.0.0.0/16"]

# ==================== #
#    10.0.0.x RANGE    #
# ==================== #
subnet_name = "subnet-app"
subnet_address_prefixes = ["10.0.0.0/24"]  # 10.0.0.0-10.0.0.255 (256 IPs)

# ==================== #
#    10.0.1.x RANGE    #
# ==================== #
subnet_name_agw = "AppGatewaySubnet"
subnet_address_prefixes_agw = ["10.0.1.0/26"]  # 10.0.1.0-10.0.1.63 (64 IPs)

subnet_name_pgsql = "db-snet"
subnet_address_prefixes_pgsql = ["10.0.1.64/26"]  # 10.0.1.64-10.0.1.127 (64 IPs)

subnet_name_vpn_gateway = "GatewaySubnet"
subnet_address_prefixes_vpn_gateway = ["10.0.1.128/26"]  # 10.0.1.128-10.0.1.191 (64 IPs)

subnet_bastion = "AzureBastionSubnet"
subnet_bastion_address_prefixes = ["10.0.1.192/26"]  # 10.0.1.192-10.0.1.255 (64 IPs)

# ==================== #
#    10.0.2.x RANGE    #
# ==================== #
# Container App Infrastructure - MUST START AT 10.0.2.0 for /23
subnet_name_container_app = "evstg-con-snet"
subnet_address_prefixes_container_app = ["10.0.2.0/23"]  # 10.0.2.0-10.0.3.255 (512 IPs)

# ==================== #
#    10.0.4.x RANGE    #
# ==================== #
# Redis Private Endpoint - MOVED to 10.0.4.x
subnet_redis_private_endpoint = "evstg-redis-pip"
subnet_address_prefixes_redis_private_endpoint = ["10.0.4.0/28"]  # 10.0.4.0-10.0.4.15 (16 IPs)

# Container App Private Endpoints - MOVED to 10.0.4.x
subnet_container_private_endpoints = "private-endpoints-subnet"
subnet_address_prefixes_container_private_endpoints = ["10.0.4.16/28"]  # 10.0.4.16-10.0.4.31 (16 IPs)

# Function App Outbound Subnet - MOVED to 10.0.4.x
function_app_outbound_subnet_name = "snet-function-app-outbound"
function_app_outbound_subnet_address_prefix = "10.0.4.32/28"  # 10.0.4.32-10.0.4.47 (16 IPs)

# Function App Private Endpoint Subnet - MOVED to 10.0.4.x
function_subnet_name = "snet-function-app-private-endpoint"
function_subnet_address_prefix = "10.0.4.48/28"  # 10.0.4.48-10.0.4.63 (16 IPs)

# ==================== #
#          VM          #
# ==================== #
public_ip_name     = "VM-pip"
allocation_method  = "Static"

nic_name  = "evstg-nic-internal"
nic_name_with_pip = "evstg-nic-external"
private_ip_address = "10.0.0.10" 

nsg_name = "evstg-nsg"

vm_name                    = "evstg-vm-qa-ci-01"
vm_computer_name           = "myvm"
vm_size                    = "Standard_B1s"
vm_admin_username          = "adminuser"
vm_admin_password          = "Pa$$w0rd@123"
vm_disable_password_auth   = false
vm_patch_mode             = "AutomaticByPlatform"
vm_zone                   = "1"
vm_secure_boot            = false
vm_vtpm_enabled           = false
vm_os_publisher           = "Canonical"
vm_os_offer               = "UbuntuServer"
vm_os_sku                 = "18.04-LTS"
vm_os_disk_size           = 30
vm_os_storage_type        = "Standard_LRS"
vm_os_disk_name           = "myvm-osdisk"
vm_os_caching             = "ReadWrite"
enable_entra_id_login = true

# ==================== #
#    ENTRA ID ACCESS   #
# ==================== #
aad_admin_principal_name = "bhairavi.r_g7cr.com#EXT#@shivamtenant23.onmicrosoft.com"
aad_admin_principal_name_lithesh = "lithesh.poojary_g7cr.com#EXT#@shivamtenant23.onmicrosoft.com"

entra_user_emails = [
  "lithesh.poojary_g7cr.com#EXT#@shivamtenant23.onmicrosoft.com",
  "bhairavi.r_g7cr.com#EXT#@shivamtenant23.onmicrosoft.com"
]

admin_users = [
  "lithesh.poojary_g7cr.com#EXT#@shivamtenant23.onmicrosoft.com",
  "bhairavi.r_g7cr.com#EXT#@shivamtenant23.onmicrosoft.com"
]

regular_users = [
  "lithesh.poojary_g7cr.com#EXT#@shivamtenant23.onmicrosoft.com",
  "bhairavi.r_g7cr.com#EXT#@shivamtenant23.onmicrosoft.com"
]

postgresql_admin_users = [
  "lithesh.poojary_g7cr.com#EXT#@shivamtenant23.onmicrosoft.com",
  "bhairavi.r_g7cr.com#EXT#@shivamtenant23.onmicrosoft.com"
]

postgresql_reader_users = [
  "lithesh.poojary_g7cr.com#EXT#@shivamtenant23.onmicrosoft.com",
  "bhairavi.r_g7cr.com#EXT#@shivamtenant23.onmicrosoft.com"
]

postgresql_group_owners = [
  "bhairavi.r_g7cr.com#EXT#@shivamtenant23.onmicrosoft.com"
]

# ==================== #
#   CONTAINER APPS     #
# ==================== #
log_analytics_name     = "law-monitoring"
environment_name = "everstage-qa"
container_app_name  = "everstage-qa-app-consumer"
container_image     = "nginx:latest"
container_name      = "app"

# ==================== #
#    CONTAINER REGISTRY#
# ==================== #
acr_name          = "evstgtestacrciqa01"
acr_sku           = "Premium"

# ==================== #
#    APPLICATION GATEWAY#
# ==================== #
agw_name          = "evstg-agwaf-ci-qa-01"
public_ip_name_agw = "everstage-agw-public-ip"
sku         = "Standard_v2"
sku_tier          = "Standard_v2"
enable_autoscaling = true
autoscale_min_capacity = 2
autoscale_max_capacity = 5

# ==================== #
#         REDIS        #
# ==================== #
redis_name = "evstg-redis-ci-qa-01"
redis_sku_name = "Premium"
redis_capacity = "1"
family = "P"
minimum_tls_version = "1.2"

# ==================== #
#       KEY VAULT      #
# ==================== #
key_vault_name          = "evstg-kv-qa-ci-01"
# certificate_name        = "everstage-ssl-cert"
# certificate_common_name = "everstage-qa.com"
owner_users = [
    "bhairavi.r@g7cr.com"
]

# ==================== #
#      POSTGRESQL      #
# ==================== #
pg_server_name   = "everstage-pgsql-qa-ci-01"  
pg_version       = "17"
pg_storage_mb    = 32768
pg_storage_tier  = "P10"
pg_admin_login   = "everstageadmin"
pg_admin_password = "Pa$$w0rd@123" 
pg_sku_name      = "GP_Standard_D2s_v3"

# ==================== #
# RECOVERY SERVICES    #
# ==================== #
recovery_vault_name                          = "everstage-recovery-qa-ci-01"
recovery_vault_sku                           = "Standard"
recovery_vault_soft_delete_enabled           = true
recovery_vault_public_network_access_enabled = true
recovery_vault_storage_mode_type             = "LocallyRedundant"
# recovery_vault_cross_region_restore_enabled  = "false"

# ==================== #
#     VPN GATEWAY      #
# ==================== #
vpn_gateway_sku    = "VpnGw1"
vpn_gateway_name = "evstg-vpn-qa-ci-01"
public_ip_name_vpn = "evstg-vpn-public-ip-ci-01"

# ==================== #
#       BASTION        #
# ==================== #
bastion_name = "evstg-bastion-qa-ci-01"

# ==================== #
#      FRONT DOOR      #
# ==================== #
front_door_name        = "evstg-front-door-qa-ci-01"
front_door_sku         = "Standard_AzureFrontDoor"
frontend_endpoint_name = "frontend-prod"
environment           = "production"
backend_pool_name        = "backend-pool-storage"
routing_rule_name        = "routing-rule-storage"
origin_name              = "storage-origin"

# ==================== #
#    STORAGE ACCOUNT   #
# ==================== #
storage_account_name             = "evstgststicwebstgqaci01"
account_tier                     = "Standard"
account_replication_type         = "LRS"
static_website_index_document    = "index.html"
static_website_error_document    = "404.html"

# ==================== #
# APPLICATION INSIGHTS #
# ==================== #
application_insights_name = "evstg-app-insights-qa-ci-01"
application_insights_type = "web"
application_insights_workspace_id = "/subscriptions/0ae31df4-fe4d-4886-82c8-5caf6ece5e91/resourceGroups/evstg-qa-network-rg-ci-01/providers/Microsoft.OperationalInsights/workspaces/managed-evstg-app-insights-ci-qa-01-ws"

# ==================== #
#     FUNCTION APP     #
# ==================== #
function_app_plan_name = "evstg-function-plan-qa-ci-01"
function_app_os_type   = "Linux"
function_app_sku_name  = "S1"

# Function App Storage Account
function_storage_account_name    = "evstgfuncstgqaci01"
storage_account_tier             = "Standard"
storage_account_replication_type = "LRS"

# Function App Configuration
function_app_name      = "evstg-func-qa-ci-01"
function_app_always_on = true
function_app_python_version = "3.11"
function_app_public_network_access_enabled = false
function_app_private_endpoint_name = "private-endpoint-function-app"
function_app_private_service_connection_name = "psc-function-app"
function_app_subnet_vnet = "func-vnet-qa-ci-01"
private_endpoint_network_policies = "Disabled"

# ==================== #
#        DNS ZONE      #
# ==================== #
central_dns_zone_name = "privatelink.centralindia.everstage.com"