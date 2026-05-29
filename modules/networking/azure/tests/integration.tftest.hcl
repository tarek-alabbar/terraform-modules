# ─────────────────────────────────────────────────────────────
#  networking / azure — integration test
#  Creates and destroys REAL cloud resources.
#  Requires cloud credentials. Run manually or nightly in CI.
#
#  terraform test -filter=integration
# ─────────────────────────────────────────────────────────────

variables {
  app_name = "testapp"
  resource_group_name = "rg-test"
  location = "uksouth"
}

run "creates_and_verifies" {
  command = apply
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

# terraform test automatically destroys resources after the run
