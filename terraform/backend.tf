# backend.tf
terraform {
  backend "s3" {
    endpoints = {
      s3  = "https://fra1.digitaloceanspaces.com"
    }
    bucket                      = "production-k8s-terraform-state"
    key                         = "terraform.tfstate"
    region                      = "fra1"
    access_key                  = ""
    secret_key                  = ""
    skip_credentials_validation = true
    skip_metadata_api_check     = true
    skip_region_validation      = true
    skip_requesting_account_id  = true
    skip_s3_checksum            = true
    use_path_style              = true
  }
}
