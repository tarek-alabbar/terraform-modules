# ─────────────────────────────────────────────────────────────
#  oidc / gcp — integration test
#  Creates and destroys REAL cloud resources.
#  Requires cloud credentials. Run manually or nightly in CI.
#
#  terraform test -filter=integration
# ─────────────────────────────────────────────────────────────

variables {
  project_name = "testapp"
  github_org = "my-github-org"
  project_id = "my-project-123"
  region = "europe-west2"
}

run "creates_and_verifies" {
  command = apply
  assert {
    condition     = output.GCP_WORKLOAD_IDENTITY_PROVIDER != null
    error_message = "GCP_WORKLOAD_IDENTITY_PROVIDER must not be null after plan"
  }
  assert {
    condition     = output.GCP_SERVICE_ACCOUNT != null
    error_message = "GCP_SERVICE_ACCOUNT must not be null after plan"
  }
}

# terraform test automatically destroys resources after the run
