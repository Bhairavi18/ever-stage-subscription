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

variable "server_id" {
  type        = string
  description = "Specifies the id of the PostgreSQL Flexible Server."
}
