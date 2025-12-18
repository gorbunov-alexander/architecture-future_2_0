terraform {
  required_version = ">= 1.8.0"

  required_providers {
    yandex = {
      source  = "yandex-cloud/yandex"
      version = "~> 0.120"
    }
  }
}

provider "yandex" {
  token     = var.token
  cloud_id  = var.cloud_id
  folder_id = var.folder_id
  zone      = var.zone
}

resource "yandex_vpc_network" "main" {
  name = "${var.project_name}-vpc"
}

resource "yandex_vpc_subnet" "public" {
  name           = "${var.project_name}-public-subnet"
  zone           = var.zone
  network_id     = yandex_vpc_network.main.id
  v4_cidr_blocks = [var.public_subnet_cidr]
}

resource "yandex_vpc_subnet" "private" {
  name           = "${var.project_name}-private-subnet"
  zone           = var.zone
  network_id     = yandex_vpc_network.main.id
  v4_cidr_blocks = [var.private_subnet_cidr]
  route_table_id = yandex_vpc_route_table.private_rt.id
}


resource "yandex_vpc_security_group" "nat_sg" {
  name        = "${var.project_name}-nat-sg"
  network_id  = yandex_vpc_network.main.id
  description = "Security group for NAT instance"

  ingress {
    protocol       = "TCP"
    description    = "SSH from allowed CIDRs"
    port           = 22
    v4_cidr_blocks = var.allowed_ssh_cidrs
  }

  egress {
    protocol       = "ANY"
    description    = "Any outbound"
    v4_cidr_blocks = ["0.0.0.0/0"]
  }
}

resource "yandex_vpc_security_group" "app_sg" {
  name        = "${var.project_name}-app-sg"
  network_id  = yandex_vpc_network.main.id
  description = "Security group for private app VM"

  ingress {
    protocol       = "TCP"
    description    = "SSH from NAT subnet"
    port           = 22
    v4_cidr_blocks = [var.public_subnet_cidr]
  }

  egress {
    protocol       = "ANY"
    description    = "Any outbound via NAT"
    v4_cidr_blocks = ["0.0.0.0/0"]
  }
}

data "yandex_compute_image" "nat_image" {
  family = "nat-instance-ubuntu"
}

data "yandex_compute_image" "app_image" {
  family = var.app_image_family
}

resource "yandex_compute_disk" "app_boot" {
  name     = "${var.project_name}-app-boot"
  type     = "network-ssd"
  size     = var.root_disk_size_gb
  zone     = var.zone
  image_id = data.yandex_compute_image.app_image.id
}

resource "yandex_compute_disk" "data" {
  name = "${var.project_name}-data-disk"
  type = "network-hdd"
  size = var.data_disk_size_gb
  zone = var.zone
}

resource "yandex_compute_instance" "nat" {
  name        = "${var.project_name}-nat-instance"
  platform_id = "standard-v3"
  zone        = var.zone

  resources {
    cores         = 2
    memory        = 2
    core_fraction = 20
  }

  boot_disk {
    initialize_params {
      image_id = data.yandex_compute_image.nat_image.id
      size     = 10
      type     = "network-hdd"
    }
  }

  network_interface {
    subnet_id          = yandex_vpc_subnet.public.id
    nat                = true           # публичный IP
    security_group_ids = [yandex_vpc_security_group.nat_sg.id]
  }

  metadata = {
    ssh-keys = "yc-user:${file(var.ssh_public_key_path)}"
  }
}

resource "yandex_compute_instance" "app" {
  name        = "${var.project_name}-app-vm"
  platform_id = "standard-v3"
  zone        = var.zone

  resources {
    cores         = var.instance_cores
    memory        = var.instance_memory_gb
    core_fraction = var.instance_core_fraction
  }

  boot_disk {
    disk_id = yandex_compute_disk.app_boot.id
  }

  secondary_disk {
    disk_id = yandex_compute_disk.data.id
  }

  network_interface {
    subnet_id          = yandex_vpc_subnet.private.id
    nat                = false
    security_group_ids = [yandex_vpc_security_group.app_sg.id]
  }

  metadata = {
    ssh-keys = "yc-user:${file(var.ssh_public_key_path)}"
  }
}

resource "yandex_vpc_route_table" "private_rt" {
  name       = "${var.project_name}-private-rt"
  network_id = yandex_vpc_network.main.id

  static_route {
    destination_prefix = "0.0.0.0/0"
    next_hop_address  = yandex_compute_instance.nat.network_interface.0.ip_address
  }
}
