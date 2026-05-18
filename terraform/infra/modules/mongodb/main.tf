resource "digitalocean_database_cluster" "mongo" {
  name       = "${var.name}-mongo"
  engine     = "mongodb"
  version    = "8"
  size       = var.node_size
  region     = var.region
  node_count = 1

  private_network_uuid = var.vpc_id
}

resource "digitalocean_database_db" "app" {
  cluster_id = digitalocean_database_cluster.mongo.id
  name       = "appdb"
}

resource "digitalocean_database_user" "app" {
  cluster_id = digitalocean_database_cluster.mongo.id
  name       = "appuser"
}