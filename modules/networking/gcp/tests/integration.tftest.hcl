# ─────────────────────────────────────────────────────────────
#  networking / gcp — integration test
#  Creates and destroys REAL cloud resources.
#  Requires cloud credentials. Run manually or nightly in CI.
#
#  terraform test -filter=integration
# ─────────────────────────────────────────────────────────────

variables {
  app_name = "testapp"
  location = "europe-west2"
  project_id = "my-project-123"
}

run "creates_and_verifies" {
  command = apply
  assert {
    condition     = output.network_id != null
    error_message = "network_id must not be null after plan"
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
