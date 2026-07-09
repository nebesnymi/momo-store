#
resource "yandex_iam_service_account" "k8s_cluster" {

  name = "momo-k8s-cluster-sa"

}

#
resource "yandex_iam_service_account" "k8s_node" {

  name = "momo-k8s-node-sa"

}
#
resource "yandex_resourcemanager_folder_iam_member" "k8s_cluster" {

  folder_id = var.folder_id

  role = "editor"

  member = "serviceAccount:${yandex_iam_service_account.k8s_cluster.id}"

}

#
resource "yandex_resourcemanager_folder_iam_member" "k8s_node" {

  folder_id = var.folder_id

  role = "container-registry.images.puller"

  member = "serviceAccount:${yandex_iam_service_account.k8s_node.id}"

}

###

resource "yandex_resourcemanager_folder_iam_member" "terraform_editor" {

  folder_id = var.folder_id

  role = "editor"

  member = "serviceAccount:ajejgfbi3r5o3bkp40te"

}
