# ─────────────────────────────────────────────────────────────
#  oidc / azure — integration test
#  Creates and destroys REAL cloud resources.
#  Requires cloud credentials. Run manually or nightly in CI.
#
#  terraform test -filter=integration
# ─────────────────────────────────────────────────────────────

variables {
  project_name = "testapp"
  github_org = "my-github-org"
}

run "creates_and_verifies" {
  command = apply
  assert {
    condition     = output.AZURE_CLIENT_ID != null
    error_message = "AZURE_CLIENT_ID must not be null after plan"
  }
  assert {
    condition     = output.AZURE_TENANT_ID != null
    error_message = "AZURE_TENANT_ID must not be null after plan"
  }
  assert {
    condition     = output.AZURE_SUBSCRIPTION_ID != null
    error_message = "AZURE_SUBSCRIPTION_ID must not be null after plan"
  }
}

# terraform test automatically destroys resources after the run
