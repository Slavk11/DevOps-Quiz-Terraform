terraform {
  required_version = ">= 1.5.6, < 2.0.0"

  required_providers {
    yandex = {
      source  = "yandex-cloud/yandex"
      version = "~> 0.199.0"
    }
  }
}