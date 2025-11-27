variable "name" {
  type        = string
  description = "Specifies the name of the PostgreSQL Firewall Rule. "
}

variable "rg_name" {
  type        = string
  description = "The name of the resource group in which the PostgreSQL Flexible Server exists."
}

variable "server_id" {
  type        = string
  description = "Specifies the id of the PostgreSQL Flexible Server."
}

variable "start_ip_address" {
  type        = string
  description = "Specifies the Start IP Address associated with this Firewall Rule."
}

variable "end_ip_address" {
  type        = number
  description = "Specifies the End IP Address associated with this Firewall Rule."
}

