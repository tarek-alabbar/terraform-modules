# ─────────────────────────────────────────────────────────────
#  container-runtime / aws — integration test
#  Creates and destroys REAL cloud resources.
#  Requires cloud credentials. Run manually or nightly in CI.
#
#  terraform test -filter=integration
# ─────────────────────────────────────────────────────────────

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

run "creates_and_verifies" {
  command = apply
  assert {
    condition     = output.url != null
    error_message = "url must not be null after plan"
  }
  assert {
    condition     = output.name != null
    error_message = "name must not be null after plan"
  }
}

# terraform test automatically destroys resources after the run
