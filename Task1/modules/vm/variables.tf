variable "name" {
  description = "Имя виртуальной машины"
  type        = string
}

variable "zone" {
  description = "Зона доступности"
  type        = string
  default     = "ru-central1-a"
}

variable "cores" {
  description = "Количество ядер vCPU"
  type        = number
}

variable "memory" {
  description = "Объём RAM, ГБ"
  type        = number
}

variable "core_fraction" {
  description = "Гарантированная доля vCPU, %"
  type        = number
  default     = 100
}

variable "disk_size" {
  description = "Размер подключаемого загрузочного диска, ГБ"
  type        = number
}

variable "disk_type" {
  description = "Тип диска"
  type        = string
  default     = "network-ssd"
}

variable "image_id" {
  description = "ID образа ОС для загрузочного диска"
  type        = string
}

variable "subnet_id" {
  description = "ID подсети, к которой подключается ВМ"
  type        = string
}

variable "ssh_user" {
  description = "Имя пользователя для SSH"
  type        = string
  default     = "ubuntu"
}

variable "ssh_key" {
  description = "Содержимое публичного SSH-ключа"
  type        = string
}

variable "nat" {
  description = "Включить NAT (публичный IP)"
  type        = bool
  default     = true
}

variable "labels" {
  description = "Метки ресурса (например, env)"
  type        = map(string)
  default     = {}
}
