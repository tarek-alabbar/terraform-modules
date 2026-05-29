# ─────────────────────────────────────────────────────────────
#  container-runtime / aws — validate test
#  Uses mock providers: no cloud credentials needed.
#  Runs on every PR in CI.
# ─────────────────────────────────────────────────────────────

mock_provider "aws" {}

variables {
  app_name = "testapp"
  location = "eu-west-2"
  image = "123456789.dkr.ecr.eu-west-2.amazonaws.com/testapp:latest"
  environment_id = "vpc-12345"
  subnet_ids = ["subnet-12345"]
  registry_server = "123456789.dkr.ecr.eu-west-2.amazonaws.com"
  registry_username = "AWS"
  registry_password = "password"
}

run "accepts_valid_inputs" {
  command = plan
  assert {
    condition     = output.url != null
    error_message = "url must not be null after plan"
  }
  assert {
    condition     = output.name != null
    error_message = "name must not be null after plan"
  }
}

run "rejects_empty_app_name" {
  command = plan
  variables { app_name = "" }
  expect_failures = [var.app_name]
}
