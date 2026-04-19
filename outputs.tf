output "network_id" {
  description = "VPC network ID"
  value       = yandex_vpc_network.main.id
}

output "subnet_id" {
  description = "Subnet ID"
  value       = yandex_vpc_subnet.main.id
}

output "registry_id" {
  description = "Container registry ID"
  value       = yandex_container_registry.main.id
}

output "registry_name" {
  description = "Container registry name"
  value       = yandex_container_registry.main.name
}

output "bucket_names" {
  description = "Object Storage bucket names"
  value       = [for b in yandex_storage_bucket.buckets : b.bucket]
}

output "kubernetes_cluster_id" {
  description = "Managed Kubernetes cluster ID"
  value       = yandex_kubernetes_cluster.main.id
}

output "kubernetes_cluster_name" {
  description = "Managed Kubernetes cluster name"
  value       = yandex_kubernetes_cluster.main.name
}

output "node_group_id" {
  description = "Kubernetes node group ID"
  value       = yandex_kubernetes_node_group.main.id
}