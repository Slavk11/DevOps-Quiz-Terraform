resource "yandex_container_registry" "main" {
  name      = "${var.bucket_prefix}-registry"
  folder_id = var.folder_id
}