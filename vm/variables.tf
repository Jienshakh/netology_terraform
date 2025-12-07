###cloud vars
variable "cloud_id" {
  type        = string
  description = "https://cloud.yandex.ru/docs/resource-manager/operations/cloud/get-id"
}

variable "folder_id" {
  type        = string
  description = "https://cloud.yandex.ru/docs/resource-manager/operations/folder/get-id"
}

variable "default_zone" {
  type        = string
  default     = "ru-central1-a"
  description = "https://cloud.yandex.ru/docs/overview/concepts/geo-scope"
}

###common vars

variable "username" {
  type = string
}

variable "ssh_public_key" {
  type        = string
  description = "Location of SSH public key."
}

variable packages {
  type    = list
  default = [
    "vim",
    "nginx"
  ]
}


### S3
/*
variable "access_key" {
  type = string
}

variable "secret_key" {
  type = string
}
*/
