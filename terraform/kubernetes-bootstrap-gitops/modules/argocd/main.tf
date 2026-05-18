resource "helm_release" "argocd" {
  name             = "argocd"
  repository       = "https://argoproj.github.io/argo-helm"
  chart            = "argo-cd"
  namespace        = "argocd"
  create_namespace = true

  timeout = 600

  values = [
    yamlencode({
      server = {
        replicas = 2

        service = {
          type = "LoadBalancer"
        }
      }

      repoServer = {
        replicas = 2
      }

      applicationSet = {
        replicas = 2
      }
    })
  ]
}

resource "kubernetes_manifest" "root_project" {
  manifest = {
    apiVersion = "argoproj.io/v1alpha1"
    kind       = "AppProject"

    metadata = {
      name      = "platform"
      namespace = "argocd"
    }

    spec = {
      description = "Platform Project"

      sourceRepos = ["*"]

      destinations = [
        {
          namespace = "*"
          server    = "https://kubernetes.default.svc"
        }
      ]

      clusterResourceWhitelist = [
        {
          group = "*"
          kind  = "*"
        }
      ]
    }
  }

  depends_on = [helm_release.argocd]
}

resource "kubernetes_manifest" "root_application" {
  manifest = {
    apiVersion = "argoproj.io/v1alpha1"
    kind       = "Application"

    metadata = {
      name      = "root-app"
      namespace = "argocd"
    }

    spec = {
      project = "platform"

      source = {
        repoURL        = var.repo_url
        targetRevision = var.branch
        path           = "kubernetes/argocd/applications"
      }

      destination = {
        server    = "https://kubernetes.default.svc"
        namespace = "argocd"
      }

      syncPolicy = {
        automated = {
          prune    = true
          selfHeal = true
        }

        syncOptions = [
          "CreateNamespace=true"
        ]
      }
    }
  }

  depends_on = [
    helm_release.argocd,
    kubernetes_manifest.root_project
  ]
}