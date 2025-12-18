variable "project_name" {
  description = "Имя проекта, используется в именах и тегах"
  type        = string
}

variable "token" {
  description = "токен"
  type        = string
  sensitive   = true
}

variable "cloud_id" {
  description = "ID облака"
  type        = string
}

variable "folder_id" {
  description = "ID каталога"
  type        = string
}

variable "zone" {
  description = "Зона доступности"
  type        = string
  default     = "ru-central1-a"
}

variable "public_subnet_cidr" {
  description = "CIDR публичной подсети"
  type        = string
  default     = "10.0.1.0/24"
}

variable "private_subnet_cidr" {
  description = "CIDR приватной подсети"
  type        = string
  default     = "10.0.2.0/24"
}

variable "allowed_ssh_cidrs" {
  description = "Список подсетей, с которых разрешён SSH на NAT-инстанс"
  type        = list(string)
}

variable "app_image_family" {
  description = "Семейство образа для app ВМ"
  type        = string
  default     = "ubuntu-2204-lts"
}

variable "instance_cores" {
  description = "Кол-во vCPU для app ВМ"
  type        = number
  default     = 2
}

variable "instance_memory_gb" {
  description = "Объём RAM для app ВМ, ГБ"
  type        = number
  default     = 4
}

variable "instance_core_fraction" {
  description = "Базовая производительность vCPU (core_fraction)"
  type        = number
  default     = 20
}

variable "root_disk_size_gb" {
  description = "Размер рут диска app ВМ"
  type        = number
  default     = 20
}

variable "data_disk_size_gb" {
  description = "Размер дополнительного data-диска"
  type        = number
  default     = 50
}

variable "ssh_public_key_path" {
  description = "Путь к публичному SSH-ключу для доступа на ВМ"
  type        = string
}
