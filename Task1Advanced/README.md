# Task 1. Модульная инфраструктура для нескольких сред

Переиспользуемый модуль Terraform для создания виртуальной машины в Yandex Cloud.
Один модуль `vm` применяется в трёх окружениях (`dev`, `stage`, `prod`) с разными
конфигурациями через `*.tfvars`. Внутри модуля нет захардкоженных значений окружений.

## Структура

```
Task1Advanced/
├── modules/
│   └── vm/
│       ├── main.tf        # диск + ВМ + сетевой интерфейс
│       ├── variables.tf   # входные параметры модуля
│       └── outputs.tf     # выходы (id, ip, имя, id диска)
└── envs/
    ├── dev/   (dev.tfvars)
    ├── stage/ (stage.tfvars)
    └── prod/  (prod.tfvars)
```

## Параметры модуля (`modules/vm/variables.tf`)

| Переменная | Назначение | Default |
|---|---|---|
| `name` | Имя ВМ | — |
| `zone` | Зона | `ru-central1-a` |
| `cores` | Количество ядер vCPU | — |
| `memory` | RAM, ГБ | — |
| `core_fraction` | Гарантированная доля vCPU, % | `100` |
| `disk_size` | Размер загрузочного диска, ГБ | — |
| `disk_type` | Тип диска | `network-ssd` |
| `image_id` | ID образа ОС | — |
| `subnet_id` | ID подсети | — |
| `ssh_user` | Пользователь SSH | `ubuntu` |
| `ssh_key` | Публичный SSH-ключ | — |
| `nat` | Публичный IP | `true` |
| `labels` | Метки ресурса | `{}` |

## Выходы модуля (`modules/vm/outputs.tf`)

`instance_id`, `instance_name`, `internal_ip`, `external_ip`, `boot_disk_id`.

## Конфигурации окружений

| Параметр | dev | stage | prod |
|---|---|---|---|
| cores | 2 | 4 | 8 |
| memory, ГБ | 2 | 8 | 32 |
| disk_size, ГБ | 15 | 50 | 200 |
| disk_type | network-hdd | network-ssd | network-ssd |

## Запуск

Перед запуском подставьте реальные значения `cloud_id`, `folder_id`, `image_id`,
`subnet_id`, `ssh_key` в соответствующий `*.tfvars`.

```bash
# dev
cd envs/dev
terraform init
terraform plan  -var-file=dev.tfvars
terraform apply -var-file=dev.tfvars

# stage
cd ../stage
terraform init
terraform apply -var-file=stage.tfvars

# prod
cd ../prod
terraform init
terraform apply -var-file=prod.tfvars
```

Аутентификация в Yandex Cloud — через переменную окружения
`YC_TOKEN` (или `YC_SERVICE_ACCOUNT_KEY_FILE`), чтобы не хранить токен в коде.
