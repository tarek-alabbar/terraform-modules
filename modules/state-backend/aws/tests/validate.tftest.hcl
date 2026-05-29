# ─────────────────────────────────────────────────────────────
#  state-backend / aws — validate test
#  Uses mock providers: no cloud credentials needed.
#  Runs on every PR in CI.
# ─────────────────────────────────────────────────────────────

mock_provider "aws" {}

variables {
  app_name = "testapp"
  location = "eu-west-2"
}

run "accepts_valid_inputs" {
  command = plan
  assert {
    condition     = output.bucket_name != null
    error_message = "bucket_name must not be null after plan"
  }
  assert {
    condition     = output.dynamodb_table != null
    error_message = "dynamodb_table must not be null after plan"
  }
}

run "rejects_empty_app_name" {
  command = plan
  variables { app_name = "" }
  expect_failures = [var.app_name]
}
