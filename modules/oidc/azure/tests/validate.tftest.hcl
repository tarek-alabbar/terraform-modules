# ─────────────────────────────────────────────────────────────
#  oidc / azure — validate test
#  Uses mock providers: no cloud credentials needed.
#  Runs on every PR in CI.
# ─────────────────────────────────────────────────────────────

mock_provider "azuread" {}
mock_provider "azurerm" {}

variables {
  project_name = "testapp"
  github_org = "my-github-org"
}

run "accepts_valid_inputs" {
  command = plan
  assert {
    condition     = output.AZURE_CLIENT_ID != null
    error_message = "AZURE_CLIENT_ID must not be null after plan"
  }
  assert {
    condition     = output.AZURE_TENANT_ID != null
    error_message = "AZURE_TENANT_ID must not be null after plan"
  }
  assert {
    condition     = output.AZURE_SUBSCRIPTION_ID != null
    error_message = "AZURE_SUBSCRIPTION_ID must not be null after plan"
  }
}

run "rejects_empty_app_name" {
  command = plan
  variables { project_name = "" }
  expect_failures = [var.project_name]
}
