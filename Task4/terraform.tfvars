project_name = "task4-demo"

zone      = "ru-central1-a"

public_subnet_cidr  = "10.10.1.0/24"
private_subnet_cidr = "10.10.2.0/24"

allowed_ssh_cidrs = ["203.0.113.0/24"]

app_image_family = "ubuntu-2204-lts"

instance_cores          = 2
instance_memory_gb      = 4
instance_core_fraction  = 20
root_disk_size_gb       = 30
data_disk_size_gb       = 100

ssh_public_key_path = "~/.ssh/id_rsa.test.pub"
