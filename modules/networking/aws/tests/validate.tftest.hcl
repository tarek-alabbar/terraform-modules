# ─────────────────────────────────────────────────────────────
#  networking / aws — validate test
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
    condition     = output.vpc_id != null
    error_message = "vpc_id must not be null after plan"
  }
  assert {
    condition     = output.subnet_ids != null
    error_message = "subnet_ids must not be null after plan"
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
