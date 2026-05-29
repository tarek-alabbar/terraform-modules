# ─────────────────────────────────────────────────────────────
#  oidc / aws — validate test
#  Uses mock providers: no cloud credentials needed.
#  Runs on every PR in CI.
# ─────────────────────────────────────────────────────────────

mock_provider "aws" {}

variables {
  project_name = "testapp"
  github_org = "my-github-org"
  region = "eu-west-2"
}

run "accepts_valid_inputs" {
  command = plan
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

run "rejects_empty_app_name" {
  command = plan
  variables { project_name = "" }
  expect_failures = [var.project_name]
}
