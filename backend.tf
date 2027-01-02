terraform {
  backend "s3" {
    key          = "lab/infrastructure.tfstate"
    region       = "ap-south-1"
    encrypt      = true
    use_lockfile = true
  }
}
