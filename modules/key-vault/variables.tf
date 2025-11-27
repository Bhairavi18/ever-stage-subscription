variable "resource_group_name" {
  description = "Name of the resource group"
  type        = string
}

variable "location" {
  description = "Azure region"
  type        = string
}

variable "key_vault_name" {
  description = "Name of the Key Vault"
  type        = string
}

# variable "certificate_name" {
#   description = "Name of the certificate"
#   type        = string
#   default     = "appgw-certificate"
# }

# variable "certificate_common_name" {
#   description = "Common name for the certificate"
#   type        = string
#   default     = "appgw.example.com"
# }

# variable "certificate_organization" {
#   description = "Organization name for the certificate"
#   type        = string
#   default     = "Example Org"
# }

# variable "certificate_san_dns_names" {
#   description = "Subject Alternative Names for the certificate"
#   type        = list(string)
#   default     = []
# }

# variable "application_gateway_principal_id" {
#   description = "Principal ID of the Application Gateway for access policy"
#   type        = string
# }

variable "owner_users" {
  description = "List of user principal names to assign Owner role"
  type        = list(string)
  default     = []
}