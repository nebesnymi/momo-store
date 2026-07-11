terraform {

  backend "s3" {

    bucket = "momo-terraform-state-s14605913"

    region = "ru-central1"

    key = "momo-store/prod/terraform.tfstate"


    endpoints = {
      s3 = "https://storage.yandexcloud.net"
    }


    skip_region_validation = true

    skip_credentials_validation = true

    skip_requesting_account_id = true

    use_path_style = true

  }

}
