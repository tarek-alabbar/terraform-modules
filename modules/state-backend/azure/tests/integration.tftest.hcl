# ─────────────────────────────────────────────────────────────
#  state-backend / azure — integration test
#  Creates and destroys REAL cloud resources.
#  Requires cloud credentials. Run manually or nightly in CI.
#
#  terraform test -filter=integration
# ─────────────────────────────────────────────────────────────

variables {
  app_name = "testapp"
  location = "uksouth"
}

run "creates_and_verifies" {
  command = apply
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

# terraform test automatically destroys resources after the run
