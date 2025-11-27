variable "environment_name" {
  type = string
}

variable "location" {
  type = string
}

variable "vnet" {
  type = string   
}
variable "resource_group_name" {
  type = string
}

variable "log_analytics_workspace_id" {
  type = string
}

variable "container_app_name" {
  type = string
}

variable "revision_mode" {
  type    = string
  default = "Single"
}

variable "identity_type" {
  type    = string
  default = "SystemAssigned"
}

variable "user_assigned_identity_ids" {
  type    = list(string)
  default = []
}

variable "container_name" {
  type    = string
}

variable "container_image" {
  type = string
}

variable "container_cpu" {
  type    = number
  default = 0.25
}

variable "container_memory" {
  type    = string
  default = "0.5Gi"
}

variable "revision_suffix" {
  type    = string
  default = "v1"
}

# NOT NEEDED - These variables are defined but not used in the current main.tf
variable "ingress_external_enabled" {
  type    = bool
  default = false
}

variable "ingress_target_port" {
  type    = number
  default = 80
}

# variable "ingress_allow_insecure" {
#   type    = bool
#   default = false
# }
variable "traffic_weight_percentage" {
  type    = number
  default = 100
  description = "Percentage of traffic to route to the latest revision"
}

# variable "environment_variables" {
#   type    = map(string)
#   default = {}
# }

# variable "secrets" {
#   type = list(object({
#     name  = string
#     value = string
#   }))
#   default = []
# }

# variable "scale_min_replicas" {
#   type    = number
#   default = 1
# }

# variable "scale_max_replicas" {
#   type    = number
#   default = 3
# }

# variable "tags" {
#   type    = map(string)
#   default = {}
# }

# variable "create_dapr_component" {
#   type    = bool
#   default = false
# }

# variable "dapr_component_name" {
#   type    = string
#   default = "blobstate"
# }

# variable "dapr_component_type" {
#   type    = string
#   default = "state.azure.blobstorage"
# }

variable "infrastructure_subnet_id" {
  description = "The ID of the subnet for Container App Environment VNet integration"
  type        = string
}