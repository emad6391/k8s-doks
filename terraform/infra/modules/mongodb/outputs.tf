output "uri" {
  value     = digitalocean_database_cluster.mongo.uri
  sensitive = true
}

output "host" {
  value = digitalocean_database_cluster.mongo.host
}


