resource "yandex_iam_service_account" "storage_sa" {
  name      = "tf-storage-sa"
  folder_id = var.folder_id
}

resource "yandex_resourcemanager_folder_iam_member" "storage_admin" {
  folder_id = var.folder_id
  role      = "storage.admin"
  member    = "serviceAccount:${yandex_iam_service_account.storage_sa.id}"
}

resource "yandex_iam_service_account_static_access_key" "storage_key" {
  service_account_id = yandex_iam_service_account.storage_sa.id
  description        = "Static access key for Object Storage"
}

resource "yandex_storage_bucket" "buckets" {
  for_each = local.bucket_names

  access_key = yandex_iam_service_account_static_access_key.storage_key.access_key
  secret_key = yandex_iam_service_account_static_access_key.storage_key.secret_key

  bucket = each.value
  acl    = "private"

  versioning {
    enabled = true
  }
}