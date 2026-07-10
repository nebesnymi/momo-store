output "network_id" {

  value = yandex_vpc_network.momo.id

}


output "subnet_id" {

  value = yandex_vpc_subnet.momo.id

}


output "registry_id" {

  value = yandex_container_registry.momo.id

}

output "security_group_id" {

  value = yandex_vpc_security_group.k8s.id

}
#
output "cluster_id" {
  value = yandex_kubernetes_cluster.momo.id
}


output "cluster_endpoint" {
  value = yandex_kubernetes_cluster.momo.master[0].external_v4_endpoint
}


output "node_group_id" {
  value = yandex_kubernetes_node_group.momo.id
}
