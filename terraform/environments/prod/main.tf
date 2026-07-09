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

resource "yandex_iam_service_account" "k8s_cluster" {

  name = "momo-k8s-cluster-sa"

}


resource "yandex_iam_service_account" "k8s_node" {

  name = "momo-k8s-node-sa"

}

resource "yandex_resourcemanager_folder_iam_member" "k8s_cluster" {

  folder_id = var.folder_id

  role = "editor"

  member = "serviceAccount:${yandex_iam_service_account.k8s_cluster.id}"

}


resource "yandex_resourcemanager_folder_iam_member" "k8s_node" {

  folder_id = var.folder_id

  role = "container-registry.images.puller"

  member = "serviceAccount:${yandex_iam_service_account.k8s_node.id}"

}

###
resource "yandex_kubernetes_cluster" "momo" {

  name = "momo-k8s"

  network_id = yandex_vpc_network.momo.id


  master {

    version = "1.34"


    zonal {

      zone = var.zone

      subnet_id = yandex_vpc_subnet.momo.id

    }


    public_ip = true


    security_group_ids = [
      yandex_vpc_security_group.k8s.id
    ]

  }


  service_account_id = yandex_iam_service_account.k8s_cluster.id

  node_service_account_id = yandex_iam_service_account.k8s_node.id


  release_channel = "STABLE"

}
###
resource "yandex_resourcemanager_folder_iam_member" "terraform_editor" {

  folder_id = var.folder_id

  role = "editor"

  member = "serviceAccount:ajejgfbi3r5o3bkp40te"

}
