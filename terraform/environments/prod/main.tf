resource "yandex_vpc_network" "momo" {

  name = "momo-network"

}
resource "yandex_vpc_subnet" "momo" {

  name = "momo-subnet"

  zone = var.zone

  network_id = yandex_vpc_network.momo.id


  v4_cidr_blocks = [
    "10.128.0.0/24"
  ]

}

resource "yandex_container_registry" "momo" {

  name = "momo-registry"

}
