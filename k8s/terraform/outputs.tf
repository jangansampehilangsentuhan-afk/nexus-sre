output "cluster_name" {
  value = google_container_cluster.nexus_cluster.name
}

output "bucket_name" {
  value = google_storage_bucket.nexus_bucket.name
}