variable "folder_id" {
  description = "Yandex Cloud folder ID"
  type        = string
}

variable "bucket_prefix" {
  description = "Prefix for bucket names"
  type        = string
}

# variable "filename" {
#   description = "Name of file for local output"
#   type        = string
#   default     = "output.txt"
# }

variable "zone" {
  description = "Default availability zone"
  type        = string
  default     = "ru-central1-d"
}

variable "network_name" {
  description = "VPC network name"
  type        = string
}

variable "subnet_name" {
  description = "Subnet name"
  type        = string
}

variable "subnet_cidr" {
  description = "CIDR block for the subnet"
  type        = string
  default     = "10.10.0.0/24"
}