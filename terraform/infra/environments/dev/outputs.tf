output "kube_host" {
  value = module.doks.endpoint
}

output "kube_token" {
  value     = module.doks.kube_token
  sensitive = true
}

output "kube_ca" {
  value = module.doks.cluster_ca_certificate
}

output "cluster_name" {
  value = module.doks.cluster_name
}

output "mongo_uri" {
  value     = module.mongodb.uri
  sensitive = true
}