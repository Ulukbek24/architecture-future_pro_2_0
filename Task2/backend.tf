terraform {
  required_providers {
    yandex = {
      source = "yandex-cloud/yandex"
    }
  }

  # Удалённое состояние в S3-совместимом хранилище (Yandex Object Storage / MinIO / AWS S3).
  # Состояние НЕ хранится локально.
  backend "s3" {
    endpoints = {
      s3 = "https://storage.yandexcloud.net" # для MinIO: http://minio:9000
    }
    bucket = "future20-tfstate"
    key    = "infra/terraform.tfstate"
    region = "ru-central1"

    # Блокировка состояния через таблицу DynamoDB-совместимого сервиса (опционально).
    # dynamodb_endpoint = "https://docapi.serverless.yandexcloud.net/..."
    # dynamodb_table    = "tflock"

    # Совместимость с не-AWS S3
    skip_region_validation      = true
    skip_credentials_validation = true
    skip_requesting_account_id  = true
    skip_s3_checksum            = true
  }
}
