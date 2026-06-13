output "instance_id" {
  description = "ID созданной виртуальной машины"
  value       = yandex_compute_instance.vm.id
}

output "instance_name" {
  description = "Имя виртуальной машины"
  value       = yandex_compute_instance.vm.name
}

output "internal_ip" {
  description = "Внутренний IP-адрес"
  value       = yandex_compute_instance.vm.network_interface.0.ip_address
}

output "external_ip" {
  description = "Внешний IP-адрес (если включён NAT)"
  value       = var.nat ? yandex_compute_instance.vm.network_interface.0.nat_ip_address : null
}

output "boot_disk_id" {
  description = "ID загрузочного диска"
  value       = yandex_compute_disk.boot.id
}
