# ─────────────────────────────────────────────────────────────
#  networking / azure — validate test
#  Uses mock providers: no cloud credentials needed.
#  Runs on every PR in CI.
# ─────────────────────────────────────────────────────────────

mock_provider "azurerm" {}

variables {
  app_name = "testapp"
  resource_group_name = "rg-test"
  location = "uksouth"
}

run "accepts_valid_inputs" {
  command = plan
  assert {
    condition     = output.vnet_id != null
    error_message = "vnet_id must not be null after plan"
  }
  assert {
    condition     = output.subnet_id != null
    error_message = "subnet_id must not be null after plan"
  }
  assert {
    condition     = output.environment_id != null
    error_message = "environment_id must not be null after plan"
  }
}

run "rejects_empty_app_name" {
  command = plan
  variables { app_name = "" }
  expect_failures = [var.app_name]
}
