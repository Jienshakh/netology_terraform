resource "yandex_iam_service_account" "sa" {
  name        = "sa-s3-rw"
  description = "sa for s3 rw"
  folder_id   = var.folder_id
}

resource "yandex_resourcemanager_folder_iam_member" "admin-account-iam" {
  folder_id   = var.folder_id
  role        = "storage.editor"
  member      = "serviceAccount:${yandex_iam_service_account.sa.id}"
}

resource "yandex_iam_service_account_static_access_key" "sa_static_key" {
  service_account_id = yandex_iam_service_account.sa.id
  description        = "Static access key for SA to write to S3 bucket"
}


### S3 bucket

# To always have a unique bucket name in this example
resource "random_string" "unique_id" {
  length  = 8
  upper   = false
  lower   = true
  numeric = true
  special = false
}

module "s3" {
  source = "git::https://github.com/terraform-yc-modules/terraform-yc-s3.git?ref=e4017d77de83fe105604fa7b012bc809a77c2fa2"

  bucket_name = "simple-bucket-${random_string.unique_id.result}"
  max_size    = 1073741824
  versioning  = {
    enabled = true
  }
}



