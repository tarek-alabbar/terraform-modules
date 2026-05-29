# ─────────────────────────────────────────────────────────────
#  Registry / Azure — validate test
#  Uses mock provider: no cloud credentials needed.
#  Runs on every PR in CI.
# ─────────────────────────────────────────────────────────────

mock_provider "azurerm" {}

variables {
  app_name            = "testapp"
  resource_group_name = "rg-test"
  location            = "uksouth"
}

run "accepts_valid_inputs" {
  command = plan
  assert {
    condition     = var.app_name != ""
    error_message = "app_name must not be empty"
  }
}

run "rejects_empty_app_name" {
  command = plan
  variables { app_name = "" }
  expect_failures = [var.app_name]
}
