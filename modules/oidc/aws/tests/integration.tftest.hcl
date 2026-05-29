# ─────────────────────────────────────────────────────────────
#  oidc / aws — integration test
#  Creates and destroys REAL cloud resources.
#  Requires cloud credentials. Run manually or nightly in CI.
#
#  terraform test -filter=integration
# ─────────────────────────────────────────────────────────────

variables {
  project_name = "testapp"
  github_org = "my-github-org"
  region = "eu-west-2"
}

run "creates_and_verifies" {
  command = apply
  assert {
    condition     = output.AWS_ROLE_ARN != null
    error_message = "AWS_ROLE_ARN must not be null after plan"
  }
  assert {
    condition     = output.AWS_REGION != null
    error_message = "AWS_REGION must not be null after plan"
  }
  assert {
    condition     = output.AWS_ACCOUNT_ID != null
    error_message = "AWS_ACCOUNT_ID must not be null after plan"
  }
}

# terraform test automatically destroys resources after the run
