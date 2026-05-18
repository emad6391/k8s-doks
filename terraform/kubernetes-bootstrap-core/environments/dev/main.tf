module "ingress_nginx" {
  source = "../../../modules/ingress-nginx"
}

module "cert_manager" {
  source = "../../../modules/cert-manager"
}

module "argocd" {
  source = "../../../modules/argocd"

  depends_on = [
    module.ingress_nginx,
    module.cert_manager
  ]
}