variable "name" {}
variable "region" {}
variable "vpc_id" {}

variable "node_size" {
  default = "db-s-1vcpu-1gb"
}

terraform {
  required_providers {
    digitalocean = {
      source  = "digitalocean/digitalocean"
      version = "~> 2.0"
    }
  }
}