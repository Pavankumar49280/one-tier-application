terraform {
  backend "s3" {
    bucket       = "pavan-devops-2027"
    key          = "onetier/terraform.tfstate"
    region       = "us-east-2"
    use_lockfile = true
  }
}