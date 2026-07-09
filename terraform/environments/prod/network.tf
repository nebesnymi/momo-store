#
resource "yandex_vpc_network" "momo" {

  name = "momo-network"

}
#
resource "yandex_vpc_subnet" "momo" {

  name = "momo-subnet"

  zone = var.zone

  network_id = yandex_vpc_network.momo.id


  v4_cidr_blocks = [
    "10.128.0.0/24"
  ]

}
#
resource "yandex_vpc_security_group" "k8s" {

  name = "momo-k8s-security-group"

  network_id = yandex_vpc_network.momo.id


  ingress {
    protocol       = "TCP"
    description    = "Kubernetes API"
    v4_cidr_blocks = ["0.0.0.0/0"]
    port           = 6443
  }


  ingress {
    protocol       = "TCP"
    description    = "HTTP"
    v4_cidr_blocks = ["0.0.0.0/0"]
    port           = 80
  }


  ingress {
    protocol       = "TCP"
    description    = "HTTPS"
    v4_cidr_blocks = ["0.0.0.0/0"]
    port           = 443
  }


  ingress {
    protocol    = "TCP"
    description = "Node communication"
    v4_cidr_blocks = [
      "10.128.0.0/24"
    ]
    from_port = 30000
    to_port   = 32767
  }


  egress {
    protocol = "ANY"
    v4_cidr_blocks = [
      "0.0.0.0/0"
    ]
  }

}
