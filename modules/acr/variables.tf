variable "acrname" {
  type = string
  description = "the name of the container registry"
}

variable "rgname" {
  type = string
  description = "the name of the container registry"
}

variable "location" {
  type = string
  description = "the name of the container registry"
}

variable "acrsku" {
  type = string
  description = "the name of the container registry"
}

variable "tags" {
  type = map(string)
  description = "tags for this resources"
}
