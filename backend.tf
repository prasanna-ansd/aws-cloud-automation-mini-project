terraform {
  backend "s3" {
    bucket = "miniproject-terraform-state"
    key    = "aws-cloud-automation-mini-project/terraform.tfstate"
    region = "ap-south-2"
    
  }
}