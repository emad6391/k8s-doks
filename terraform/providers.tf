terraform {
  required_version = ">= 1.5.0"

  required_providers {
    kubernetes = {
      source  = "hashicorp/kubernetes"
      version = "~> 2.0"
    }

    helm = {
      source  = "hashicorp/helm"
      version = "~> 2.0"
    }
  }
}

data "terraform_remote_state" "infra" {
  backend = "local"

  config = {
    path = "../../../infra/envs/dev/terraform.tfstate"
  }
}

provider "kubernetes" {
  host = data.terraform_remote_state.infra.outputs.kube_host

  token = data.terraform_remote_state.infra.outputs.kube_token

  cluster_ca_certificate = base64decode(
    data.terraform_remote_state.infra.outputs.kube_ca
  )
}

provider "helm" {
  kubernetes {
    host = data.terraform_remote_state.infra.outputs.kube_host

    token = data.terraform_remote_state.infra.outputs.kube_token

    cluster_ca_certificate = base64decode(
      data.terraform_remote_state.infra.outputs.kube_ca
    )
  }
}