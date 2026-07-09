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
