variable "front_door_name" {
  description = "The name of the Front Door profile"
  type        = string
}

variable "resource_group_name" {
  description = "The name of the resource group"
  type        = string
}

variable "sku" {
  description = "The SKU of the Front Door"
  type        = string
  default     = "Standard_AzureFrontDoor"
}

variable "frontend_endpoint_name" {
  description = "The name of the frontend endpoint"
  type        = string
}

variable "backend_pool_name" {
  description = "The name of the backend pool"
  type        = string
}

variable "routing_rule_name" {
  description = "The name of the routing rule"
  type        = string
}

variable "origin_name" {
  description = "The name of the origin"
  type        = string
}

variable "backend_hostname" {
  description = "Backend hostname for Front Door (e.g., storage account static website hostname)"
  type        = string
  default     = null  # This makes it optional
}

variable "environment" {
  description = "The environment name"
  type        = string
}