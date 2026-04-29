resource "yandex_iam_service_account" "ci_registry_sa" {
  name      = "tf-ci-registry-sa"
  folder_id = var.folder_id
}

resource "yandex_resourcemanager_folder_iam_member" "ci_registry_images_pusher" {
  folder_id = var.folder_id
  role      = "container-registry.images.pusher"
  member    = "serviceAccount:${yandex_iam_service_account.ci_registry_sa.id}"
}