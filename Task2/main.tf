provider "yandex" {
  cloud_id  = var.cloud_id
  folder_id = var.folder_id
  zone      = var.zone
}

# Демонстрационный ресурс: сеть и подсеть, развёртываемые через CI/CD.
resource "yandex_vpc_network" "this" {
  name   = "future20-${var.environment}-net"
  labels = { env = var.environment }
}

resource "yandex_vpc_subnet" "this" {
  name           = "future20-${var.environment}-subnet"
  zone           = var.zone
  network_id     = yandex_vpc_network.this.id
  v4_cidr_blocks = [var.subnet_cidr]
}
