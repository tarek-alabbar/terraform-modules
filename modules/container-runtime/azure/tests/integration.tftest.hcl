# ─────────────────────────────────────────────────────────────
#  container-runtime / azure — integration test
#  Creates and destroys REAL cloud resources.
#  Requires cloud credentials. Run manually or nightly in CI.
#
#  terraform test -filter=integration
# ─────────────────────────────────────────────────────────────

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

run "creates_and_verifies" {
  command = apply
  assert {
    condition     = output.url != null
    error_message = "url must not be null after plan"
  }
  assert {
    condition     = output.name != null
    error_message = "name must not be null after plan"
  }
}

# terraform test automatically destroys resources after the run
