terraform {
  required_version = ">= 1.5.6, < 2.0.0"

  required_providers {
    yandex = {
      source = "yandex-cloud/yandex"
      version = "~> 0.199.0"
    }

    local = {
      source  = "hashicorp/local"
      version = ">= 2.4.0"
    }

    external = {
      source  = "hashicorp/external"
      version = "~> 2.3.0"
    }
  }
}