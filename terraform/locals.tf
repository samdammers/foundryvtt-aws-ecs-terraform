locals {
  region = var.aws_region

  # Python version for the manager Lambda. One value drives the function runtime,
  # the wheels pip vendors for it, and the re-vendor trigger (see lambda.tf). Keep
  # python-version in .github/workflows/terraform.yml in step with it.
  lambda_python_version = "3.14"

  foundry_fqdn = "foundry.${var.domain}"
  origin_fqdn  = "origin.foundry.${var.domain}" # only used when use_cloudfront = true
  api_fqdn     = "api.foundry.${var.domain}"
  foundry_port = 30000

  tags = {
    Service = "foundry"
  }
}
