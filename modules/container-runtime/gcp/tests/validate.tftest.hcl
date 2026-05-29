# ─────────────────────────────────────────────────────────────
#  container-runtime / gcp — validate test
#  Uses mock providers: no cloud credentials needed.
#  Runs on every PR in CI.
# ─────────────────────────────────────────────────────────────

mock_provider "google" {}

variables {
  app_name = "testapp"
  location = "europe-west2"
  project_id = "my-project-123"
  image = "europe-west2-docker.pkg.dev/my-project-123/testapp/testapp:latest"
  environment_id = "vpc-12345"
  registry_server = "europe-west2-docker.pkg.dev"
  registry_username = "_json_key"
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
