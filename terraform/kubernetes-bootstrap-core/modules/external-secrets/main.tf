resource "helm_release" "external_secrets" {
  name             = "external-secrets"
  repository       = "https://charts.external-secrets.io"
  chart            = "external-secrets"
  namespace        = "external-secrets"
  create_namespace = true

  timeout = 600

  values = [
    yamlencode({
      installCRDs = true

      replicaCount = 2

      serviceMonitor = {
        enabled = true
      }
    })
  ]
}