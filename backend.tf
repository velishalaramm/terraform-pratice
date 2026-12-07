terraform {
  backend "s3" {
    bucket       = "ramm-terraform-backend-bucket"
    key          = "prod/terraform.tfstate"
    region       = "us-east-1"
    use_lockfile = true  # Recommended for newer versions
    encrypt      = true
  }
}