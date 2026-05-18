module "argocd" {
  source = "../../modules/argocd"

  repo_url = "https://github.com/YOUR_ORG/platform-gitops"

  branch = "main"
}