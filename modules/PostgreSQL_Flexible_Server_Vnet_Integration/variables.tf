variable "name" {
  type        = string
  description = "The name which should be used for this PostgreSQL Flexible Server."
}

variable "rg_name" {
  type        = string
  description = "The name of the Resource Group where the PostgreSQL Flexible Server should exist."
}

variable "location" {
  type        = string
  description = "The Azure Region where the PostgreSQL Flexible Server should exist."
}

variable "pg_version" {
  type        = string
  description = "The version of the PostgreSQL Flexible Server to use. Possible values are 11, 12, 13, 14, 15 and 16."
}

variable "storage_mb" {
  type        = number
  description = "The max storage allowed for the PostgreSQL Flexible Server. Possible values are 32768, 65536, 131072, 262144, 524288, 1048576, 2097152, 4193280, 4194304, 8388608, 16777216 and 33553408."
}

variable "administrator_login" {
  type        = string
  description = "The Administrator login for the PostgreSQL Flexible Server."
}

variable "administrator_password" {
  type        = string
  description = "The Password associated with the administrator_login for the PostgreSQL Flexible Server."
}

variable "sku_name" {
  type        = string
  description = "The SKU Name for the PostgreSQL Flexible Server. The name of the SKU, follows the tier + name pattern (e.g. B_Standard_B1ms, GP_Standard_D2s_v3, MO_Standard_E4s_v3)."
}

variable "private_dns_zone_name" {
  type        = string
  description = "private_dns_zone_name"
}

variable "private_dns_zone_rg_name" {
  type        = string
  description = "private_dns_zone_rg_name"
}

variable "private_dns_zone_virtual_network_link" {
  type        = string
  description = "private_dns_zone_virtual_network_link"
}

variable "private_dns_zone_virtual_network_link_virtual_network_id" {
  type        = string
  description = "private_dns_zone_virtual_network_link_virtual_network_id"
}

variable "delegated_subnet_id" {
  type        = string
  description = "The ID of the virtual network subnet to create the PostgreSQL Flexible Server"
}

variable "storage_tier" {
  type        = string
  description = "The name of storage performance tier for IOPS of the PostgreSQL Flexible Server. Possible values are P4, P6, P10, P15,P20, P30,P40, P50,P60, P70 or P80."
}

variable "aad_admins" {
  description = "List of Azure AD administrators"
  type = list(object({
    tenant_id      = string
    object_id      = string
    principal_name = string
    principal_type = string
  }))
  default = []
}

variable "aad_admin_principal_type" {
  type        = string
  description = "The Principal Type of the Azure AD Administrator (User, Group, or ServicePrincipal)"
  default     = "User"
}

variable "tags" {
  type = map(string)
  description = "tags for this resources"
}
