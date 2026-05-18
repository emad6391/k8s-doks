#terraform {
 # backend "s3" {
  #  bucket = "my-terraform-state"

   # key    = "doks/dev/terraform.tfstate"
    #region = "eu-west-1"
  #}
#}


#terraform {
 # cloud {
  #  organization = "YOUR_ORG"

  #  workspaces {
  #    name = "platform-dev-infra"
  #  }
 # }

 # required_version = ">= 1.5.0"

  #required_providers {
    #digitalocean = {
    #  source  = "digitalocean/digitalocean"
   #   version = "~> 2.0"
  #  }
 # }
#}