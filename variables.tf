variable "folder_id" {
  description = "Yandex Cloud folder ID"
  type        = string
}

variable "bucket_prefix" {
  description = "Prefix for bucket names"
  type        = string
}

variable "filename" {
  description = "Name of file for local output"
  type        = string
  default     = "output.txt"
}