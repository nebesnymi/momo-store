resource "yandex_kubernetes_node_group" "momo" {

  cluster_id = yandex_kubernetes_cluster.momo.id

  name = "momo-workers"


  version = yandex_kubernetes_cluster.momo.master[0].version


  instance_template {

    platform_id = "standard-v3"


    resources {

      cores  = 2
      memory = 4
    }


    boot_disk {

      type = "network-hdd"
      size = 64

    }


    scheduling_policy {

      preemptible = true

    }


    network_interface {

      nat = true

      subnet_ids = [
        yandex_vpc_subnet.momo.id
      ]

    }

  }


  scale_policy {

    fixed_scale {

      size = 2

    }

  }


  allocation_policy {

    location {

      zone = var.zone

    }

  }


  deploy_policy {

    max_expansion = 1

    max_unavailable = 1

  }

}
