terraform {
  required_providers {
    yandex = {
      source = "yandex-cloud/yandex"
    }
  }
}

resource "yandex_compute_disk" "boot" {
  name     = "${var.name}-boot-disk"
  type     = var.disk_type
  zone     = var.zone
  size     = var.disk_size
  image_id = var.image_id
  labels   = var.labels
}

resource "yandex_compute_instance" "vm" {
  name   = var.name
  zone   = var.zone
  labels = var.labels

  resources {
    cores         = var.cores
    memory        = var.memory
    core_fraction = var.core_fraction
  }

  boot_disk {
    disk_id = yandex_compute_disk.boot.id
  }

  network_interface {
    subnet_id = var.subnet_id
    nat       = var.nat
  }

  metadata = {
    ssh-keys = "${var.ssh_user}:${var.ssh_key}"
  }
}
