# ─────────────────────────────────────────────────────────────
#  networking / aws — integration test
#  Creates and destroys REAL cloud resources.
#  Requires cloud credentials. Run manually or nightly in CI.
#
#  terraform test -filter=integration
# ─────────────────────────────────────────────────────────────

variables {
  app_name = "testapp"
  location = "eu-west-2"
}

run "creates_and_verifies" {
  command = apply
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

# terraform test automatically destroys resources after the run
