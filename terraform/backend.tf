terraform {
  backend "s3" {
    bucket       = "novamart-terraform-state-938949345498-ap-southeast-2"
    key          = "novamart/terraform.tfstate"
    region       = "ap-southeast-2"
    encrypt      = true
    use_lockfile = true
  }
}
