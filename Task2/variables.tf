variable "cloud_id" {
  type = string
}

variable "folder_id" {
  type = string
}

variable "zone" {
  type    = string
  default = "ru-central1-a"
}

variable "environment" {
  type    = string
  default = "dev"
}

variable "subnet_cidr" {
  type    = string
  default = "10.10.0.0/24"
}
