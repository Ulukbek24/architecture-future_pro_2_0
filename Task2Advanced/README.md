# Task 2. Интеграция с CI/CD и удалённым хранением состояния

Автоматизация развёртывания инфраструктуры через CI/CD с хранением Terraform-state
в S3-совместимом хранилище (Yandex Object Storage / MinIO / AWS S3). Локально state
не хранится.

## Файлы

| Файл | Назначение |
|---|---|
| `backend.tf` | Конфигурация `backend "s3"` — удалённый state |
| `main.tf` | Провайдер + демонстрационные ресурсы (VPC network + subnet) |
| `variables.tf`, `outputs.tf` | Переменные и выходы |
| `dev.tfvars` | Параметры окружения dev |
| `.gitlab-ci.yml` | Пайплайн GitLab CI (validate → plan → apply) |
| `github-actions-terraform.yml` | Аналог для GitHub Actions |

## Удалённый state (backend)

`backend.tf` настраивает `backend "s3"`:
- `bucket` — заранее созданный бакет (`future20-tfstate`);
- `key` — путь к файлу состояния внутри бакета;
- `endpoints.s3` — адрес хранилища (Yandex `storage.yandexcloud.net` или MinIO `http://minio:9000`);
- `skip_*` — флаги совместимости для не-AWS S3.

Бакет создаётся один раз заранее (вне этого пайплайна), чтобы не было «курицы и яйца»
с состоянием.

## Пайплайн

Три стадии:
1. **validate** — `terraform fmt -check` + `terraform validate`;
2. **plan** — `terraform plan -var-file=dev.tfvars -out=tfplan`, план сохраняется как артефакт;
3. **apply** — `terraform apply tfplan`, запускается **только вручную** (`when: manual` в GitLab /
   `environment: production` с approval в GitHub Actions) и только на ветке `main`.

## Безопасность и изоляция

- Креды (`AWS_ACCESS_KEY_ID`, `AWS_SECRET_ACCESS_KEY`, `YC_TOKEN`) хранятся в
  CI/CD Variables / GitHub Secrets как masked & protected, **не в репозитории**.
- `apply` отделён от `plan` и требует ручного подтверждения — защита от случайных
  изменений в проде.
- State в общем бакете → одно состояние истины, отсутствие дрейфа между разработчиками;
  при необходимости включается блокировка state.
- Разные окружения изолируются разными `key`/бакетами и `*.tfvars`.

## Локальный прогон

```bash
cd Task2Advanced
export AWS_ACCESS_KEY_ID=...      # ключ сервисного аккаунта
export AWS_SECRET_ACCESS_KEY=...
export YC_TOKEN=...

terraform init
terraform plan  -var-file=dev.tfvars -out=tfplan
terraform apply tfplan
```
