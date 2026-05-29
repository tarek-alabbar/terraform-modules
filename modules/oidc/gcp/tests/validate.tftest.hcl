# ─────────────────────────────────────────────────────────────
#  oidc / gcp — validate test
#  Uses mock providers: no cloud credentials needed.
#  Runs on every PR in CI.
# ─────────────────────────────────────────────────────────────

mock_provider "google" {}

variables {
  project_name = "testapp"
  github_org = "my-github-org"
  project_id = "my-project-123"
  region = "europe-west2"
}

run "accepts_valid_inputs" {
  command = plan
  assert {
    condition     = output.GCP_WORKLOAD_IDENTITY_PROVIDER != null
    error_message = "GCP_WORKLOAD_IDENTITY_PROVIDER must not be null after plan"
  }
  assert {
    condition     = output.GCP_SERVICE_ACCOUNT != null
    error_message = "GCP_SERVICE_ACCOUNT must not be null after plan"
  }
}

run "rejects_empty_app_name" {
  command = plan
  variables { project_name = "" }
  expect_failures = [var.project_name]
}
