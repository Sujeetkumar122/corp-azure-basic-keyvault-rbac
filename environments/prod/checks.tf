check "environment_name_validation" {
  assert {
    condition     = var.environment == "prod"
    error_message = "Production environment must be set to prod."
  }
}
