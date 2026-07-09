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
