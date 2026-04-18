variable "folder_id" {
  description = "Yandex Cloud folder ID"
  type        = string
}

variable "bucket_prefix" {
  description = "Prefix for bucket names"
  type        = string
}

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

variable "cluster_name" {
  description = "Managed Kubernetes cluster name"
  type        = string
}

variable "k8s_version" {
  description = "Kubernetes version"
  type        = string
  default     = "1.30"
}

variable "node_count" {
  description = "Number of nodes in the node group"
  type        = number
  default     = 2
}

variable "node_cores" {
  description = "Number of CPU cores per node"
  type        = number
  default     = 2
}

variable "node_memory" {
  description = "Amount of RAM per node in GB"
  type        = number
  default     = 4
}

variable "dns_zone_name" {
  description = "Internal name of DNS zone resource"
  type        = string
  default     = "infra-project-hex-zone"
}

variable "domain_name" {
  description = "Domain name with trailing dot"
  type        = string
}
