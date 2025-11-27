locals {
  # Load the entire yaml
  full_config = yamldecode(file("./config.yml"))
  
  # Select the specific environment config
  config = local.full_config[var.environment]


    
  # Deploy resources flags
  deploy_resource_group   = local.config.deploy.resource_group
  deploy_redis            = local.config.deploy.redis
  deploy_redis_pe         = local.config.deploy.redis_pe
  deploy_bastion          = local.config.deploy.bastion
  deploy_VM               = local.config.deploy.vm
  deploy_log_analytics    = local.config.deploy.log_analytics
  deploy_container_apps   = local.config.deploy.container_apps
  deploy_container_apps_pe = local.config.deploy.container_apps_pe
  deploy_container_registry = local.config.deploy.container_registry
  deploy_container_registry_pe = local.config.deploy.container_registry_pe
  deploy_app_gateway      = local.config.deploy.app_gateway
  deploy_key_vault        = local.config.deploy.key_vault
  deploy_postgres_sql     = local.config.deploy.postgresql
  deploy_recovery_Service_vault = local.config.deploy.recovery_Service_vault
  deploy_vpn_gateway      = local.config.deploy.vpn_gateway
  deploy_storage_account  = local.config.deploy.storage
  deploy_front_door       = local.config.deploy.front_door
  deploy_application_insights = local.config.deploy.application_insights
  deploy_function_app_plan = local.config.deploy.function_app_plan
  deploy_function_app     = local.config.deploy.function_app
  deploy_function_app_pe  = local.config.deploy.function_app_pe
}
