# ─────────────────────────────────────────────────────────────
#  container-runtime / azure — validate test
#  Uses mock providers: no cloud credentials needed.
#  Runs on every PR in CI.
# ─────────────────────────────────────────────────────────────

mock_provider "azurerm" {}

variables {
  app_name = "testapp"
  resource_group_name = "rg-test"
  location = "uksouth"
  image = "myregistry.azurecr.io/testapp:latest"
  environment_id = "/subscriptions/00000000/resourceGroups/rg-test/providers/Microsoft.App/managedEnvironments/cae-test"
  registry_server = "myregistry.azurecr.io"
  registry_username = "myregistry"
  registry_password = "password"
}

run "accepts_valid_inputs" {
  command = plan
  assert {
    condition     = output.url != null
    error_message = "url must not be null after plan"
  }
  assert {
    condition     = output.name != null
    error_message = "name must not be null after plan"
  }
}

run "rejects_empty_app_name" {
  command = plan
  variables { app_name = "" }
  expect_failures = [var.app_name]
}
