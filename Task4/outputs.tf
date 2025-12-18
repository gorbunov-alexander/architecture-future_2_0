output "network_id" {
  description = "ID VPC-сети"
  value       = yandex_vpc_network.main.id
}

output "public_subnet_id" {
  description = "ID публичной подсети"
  value       = yandex_vpc_subnet.public.id
}

output "private_subnet_id" {
  description = "ID приватной подсети"
  value       = yandex_vpc_subnet.private.id
}

output "nat_public_ip" {
  description = "Публичный IP NAT-инстанса"
  value       = yandex_compute_instance.nat.network_interface.0.nat_ip_address
}

output "app_private_ip" {
  description = "Приватный IP app ВМ"
  value       = yandex_compute_instance.app.network_interface.0.ip_address
}

output "data_disk_id" {
  description = "ID data-диска"
  value       = yandex_compute_disk.data.id
}
