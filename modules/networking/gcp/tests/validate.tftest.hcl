# ─────────────────────────────────────────────────────────────
#  networking / gcp — validate test
#  Uses mock providers: no cloud credentials needed.
#  Runs on every PR in CI.
# ─────────────────────────────────────────────────────────────

mock_provider "google" {}

variables {
  app_name = "testapp"
  location = "europe-west2"
  project_id = "my-project-123"
}

run "accepts_valid_inputs" {
  command = plan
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

run "rejects_empty_app_name" {
  command = plan
  variables { app_name = "" }
  expect_failures = [var.app_name]
}
