variable "project_name" {
  type        = string
  default     = "<<APP_NAME>>"
  description = "Project name — used for the App Registration display name"

  validation {
    condition     = length(var.project_name) > 0
    error_message = "project_name must not be empty."
  }
}

variable "github_org" {
  type        = string
  default     = "<<GITHUB_ORG>>"
  description = "GitHub username or organisation (e.g. tarek-alabbar)"

  validation {
    condition     = length(var.github_org) > 0 && var.github_org != "YOUR_GITHUB_ORG"
    error_message = "github_org must be set to your GitHub username or organisation."
  }
}
