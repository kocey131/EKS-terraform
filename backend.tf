terraform {
  backend "s3" {
    bucket = "grp07-terraform-tfstate"
    key    = "prod/terraform"
    region = "eu-west-3"
    encrypt = true
  }
}

