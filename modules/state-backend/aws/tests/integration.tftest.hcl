# ─────────────────────────────────────────────────────────────
#  state-backend / aws — integration test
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
    condition     = output.bucket_name != null
    error_message = "bucket_name must not be null after plan"
  }
  assert {
    condition     = output.dynamodb_table != null
    error_message = "dynamodb_table must not be null after plan"
  }
}

# terraform test automatically destroys resources after the run
