output "namespace" {
  value = helm_release.cert_manager.namespace
}

output "release_name" {
  value = helm_release.cert_manager.name
}