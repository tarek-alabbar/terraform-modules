# ─────────────────────────────────────────────────────────────
#  Registry / Azure — integration test
#  Creates and destroys REAL cloud resources.
#  Requires Azure credentials. Run manually or nightly in CI.
#
#  terraform test -filter=integration
# ─────────────────────────────────────────────────────────────

variables {
  app_name            = "tftest${formatdate("MMDDHHmm", timestamp())}"
  resource_group_name = "rg-foundry-tests"
  location            = "uksouth"
  tags                = { managed_by = "terraform-test", temporary = "true" }
}

run "creates_registry" {
  command = apply
  assert {
    condition     = output.url != ""
    error_message = "Registry URL must not be empty after creation"
  }
  assert {
    condition     = output.name != ""
    error_message = "Registry name must not be empty after creation"
  }
}

# terraform test automatically destroys resources after the run
