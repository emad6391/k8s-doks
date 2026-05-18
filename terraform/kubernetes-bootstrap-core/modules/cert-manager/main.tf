resource "helm_release" "cert_manager" {
  name             = "cert-manager"
  repository       = "https://charts.jetstack.io"
  chart            = "cert-manager"
  namespace        = "cert-manager"
  create_namespace = true

  timeout = 600

  set {
    name  = "installCRDs"
    value = "true"
  }

  values = [
    yamlencode({
      replicaCount = 2

      prometheus = {
        enabled = true
      }
    })
  ]
}