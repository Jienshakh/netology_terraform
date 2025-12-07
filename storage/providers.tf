terraform {
  required_providers {
    yandex = {
      source = "yandex-cloud/yandex"
      version = "~>0.171.0"
    }
   
    random = {
      source  = "hashicorp/random"
      version = "~>3.7.2"    
    }

    aws = {
      source  = "hashicorp/aws"
      version = "~>6.22.1"
    }

  }
  required_version = "~>1.12.0"
 
  backend "local" {
    path = "storage.tfstate"
  }

}

provider "yandex" {
  cloud_id  = var.cloud_id
  folder_id = var.folder_id
  zone      = var.default_zone
  service_account_key_file = file("~/.authorized_key.json")
}

provider "aws" {
  region = "ru-central1"
  access_key = var.access_key
  secret_key = var.secret_key
  skip_region_validation      = true
  skip_credentials_validation = true
  skip_requesting_account_id  = true
}
