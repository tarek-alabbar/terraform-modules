variable "app_name" {
  type            = string

  validation {
    condition     = length(var.app_name) > 0
    error_message = "app_name must not be empty."
  }
}
variable "resource_group_name" {
  type            = string

  validation {
    condition     = length(var.resource_group_name) > 0
    error_message = "resource_group_name must not be empty."
  }
}
variable "location" {
  type            = string

  validation {
    condition     = length(var.location) > 0
    error_message = "location must not be empty."
  }
}
variable "vnet_cidr" {
  type            = string
  default         = "10.0.0.0/16"
}
variable "subnet_cidr" {
  type            = string
  default         = "10.0.1.0/24"
}
variable "tags" {
  type            = map(string)
  default         = {}
}
