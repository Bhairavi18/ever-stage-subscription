variable "nsg_rule_rg_name" {
  type = string
  description = "Name of the resource group"
}

variable "nsg_name" {
  type = string
  description = "Name of the network security group"
}

variable "nsgrule-name" {
  type = string
  description = "Name of the network security rule"
}

variable "nsgrule-priority" {
  type = number
  description = "Priority for the rule"
}

variable "nsgrule-direction" {
  type = string
  description = "Inbound or Outbound"
}

variable "nsgrule-access" {
  type = string
  description = "Allow"
}

variable "nsgrule-protocol" {
  type = string
  description = "TCP"
}

variable "nsgrule-source-port-range" {
  type = string
  description = "*"
}

variable "nsgrule-destination-port-range" {
  type = string
  description = "Mention the port number thet needed to be open"
}

variable "nsgrule-source-address-prefix" {
  type = string
  description = "*"
}

variable "nsgrule-destination-address-prefix" {
  type = string
  description = "*"
}