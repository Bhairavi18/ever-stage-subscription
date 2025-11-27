resource "azurerm_web_application_firewall_policy" "main" {
  name                = var.waf_policy_name
  location            = var.location
  resource_group_name = var.resource_group_name

  policy_settings {
    enabled                     = var.policy_settings.enabled
    mode                        = var.policy_settings.mode
    request_body_check          = var.policy_settings.request_body_check
    max_request_body_size_in_kb = var.policy_settings.max_request_body_size_in_kb
    file_upload_limit_in_mb     = var.policy_settings.file_upload_limit_in_mb
  }

  managed_rules {
    managed_rule_set {
      type    = var.policy_settings.managed_rule_set_type
      version = var.policy_settings.managed_rule_set_version
    }
  }
}