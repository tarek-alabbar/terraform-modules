# ─────────────────────────────────────────────────────────────
#  state-backend / azure — validate test
#  Uses mock providers: no cloud credentials needed.
#  Runs on every PR in CI.
# ─────────────────────────────────────────────────────────────

mock_provider "azurerm" {}

variables {
  app_name = "testapp"
  location = "uksouth"
}

run "accepts_valid_inputs" {
  command = plan
  assert {
    condition     = output.resource_group_name != null
    error_message = "resource_group_name must not be null after plan"
  }
  assert {
    condition     = output.storage_account_name != null
    error_message = "storage_account_name must not be null after plan"
  }
  assert {
    condition     = output.container_name != null
    error_message = "container_name must not be null after plan"
  }
}

run "rejects_empty_app_name" {
  command = plan
  variables { app_name = "" }
  expect_failures = [var.app_name]
}
