variable "app_name" {
  type            = string
  default         = "<<APP_NAME>>"

  validation {
    condition     = length(var.app_name) > 0
    error_message = "app_name must not be empty."
  }
}
variable "location" {
  type            = string
  default         = "<<REGION>>"

  validation {
    condition     = length(var.location) > 0
    error_message = "location must not be empty."
  }
}
