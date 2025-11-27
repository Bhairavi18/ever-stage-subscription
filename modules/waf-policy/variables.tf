variable "resource_group_name" {
  description = "Name of the resource group"
  type        = string
}

variable "location" {
  description = "Azure region"
  type        = string
}

variable "waf_policy_name" {
  description = "Name of the WAF policy"
  type        = string
}

variable "policy_settings" {
  description = "WAF policy settings"
  type = object({
    enabled                     = bool
    mode                        = string
    request_body_check          = bool
    max_request_body_size_in_kb = number
    file_upload_limit_in_mb     = number
    managed_rule_set_type       = string
    managed_rule_set_version    = string
  })
}