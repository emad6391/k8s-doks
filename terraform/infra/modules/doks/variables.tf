variable "name" {}
variable "region" {}
variable "vpc_id" {}

variable "node_size" {
  default = "s-2vcpu-2gb"
}

variable "min_nodes" {
  default = 1
}

variable "max_nodes" {
  default = 3
}