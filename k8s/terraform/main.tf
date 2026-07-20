resource "google_storage_bucket" "nexus_bucket" {
  name     = var.bucket_name
  location = var.region
}

resource "google_container_cluster" "nexus_cluster" {
  name     = var.cluster_name
  location = var.zone

  remove_default_node_pool = true
  initial_node_count       = 1
}

resource "google_container_node_pool" "primary_nodes" {
  name       = "primary_node_pool"
  location   = var.zone
  cluster    = google_container_cluster.nexus_cluster.name
  node_count = 1

  node_config {
    machine_type = "n1-standard-1"
    preemptible = true
    
    oauth_scopes = [
      "https://www.googleapis.com/auth/cloud-platform"
    ]
  }
}
