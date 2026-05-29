variable "app_name" {
  type            = string

  validation {
    condition     = length(var.app_name) > 0
    error_message = "app_name must not be empty."
  }
}
variable "resource_group_name" {
  type            = string
  default         = ""

  validation {
    condition     = length(var.resource_group_name) > 0
    error_message = "resource_group_name must not be empty."
  }
}
variable "location" {
  type            = string
  description     = "GCP region"

  validation {
    condition     = length(var.location) > 0
    error_message = "location must not be empty."
  }
}
variable "project_id" {
  type            = string

  validation {
    condition     = length(var.project_id) > 0
    error_message = "project_id must not be empty."
  }
}
variable "tags" {
  type            = map(string)
  default         = {}
}
