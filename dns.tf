resource "yandex_dns_zone" "main" {
  name        = var.dns_zone_name
  description = "Public DNS zone for future tasks"
  zone        = var.domain_name
  public      = true
}