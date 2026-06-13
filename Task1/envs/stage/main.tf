terraform {
  required_providers {
    yandex = {
      source = "yandex-cloud/yandex"
    }
  }
}

provider "yandex" {
  cloud_id  = var.cloud_id
  folder_id = var.folder_id
  zone      = var.zone
}

module "vm" {
  source = "../../modules/vm"

  name      = "future20-stage"
  zone      = var.zone
  cores     = var.cores
  memory    = var.memory
  disk_size = var.disk_size
  disk_type = var.disk_type
  image_id  = var.image_id
  subnet_id = var.subnet_id
  ssh_key   = var.ssh_key

  labels = {
    env = "stage"
  }
}
