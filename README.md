# Momo Store aka Пельменная №2

<img width="900" alt="image" src="https://user-images.githubusercontent.com/9394918/167876466-2c530828-d658-4efe-9064-825626cc6db5.png">

## Frontend

```bash
npm install
NODE_ENV=production VUE_APP_API_URL=http://localhost:8081 npm run serve
```

## Backend

```bash
go run ./cmd/api
go test -v ./... 
```

# Momo Store - Infrastructure & CI/CD Project

## Архитектура проекта

### Компоненты приложения
- **Backend**: Go 1.23, REST API на порту 8081
  - Метрики: `/metrics`
  - Health check: `/health`
- **Frontend**: Vue.js 3, Nginx на порту 80
  - Проксирует `/api` на бэкенд

### Инфраструктура Yandex Cloud

├── Managed Kubernetes (1.28)
│ ├── Прерываемые ВМ (standard-v2, 2 vCPU, 4 GB RAM)
│ └── Ingress NGINX + ALB
├── Container Registry
├── Object Storage (S3)
│ ├── Terraform state
│ └── Статика
└── Мониторинг
├── Prometheus (kube-prometheus-stack)
└── Grafana

### CI/CD пайплайн
Lint → Test → Build (Kaniko) → Release → Deploy (ручной)


- Ветвление: Trunk-Based (main/master)
- Версионирование: SemVer через Git-теги
- Артефакты: Docker-образы в Container Registry с тегами `latest`, `sha`, `vX.Y.Z`

## Быстрый старт

### Требования
- Yandex Cloud аккаунт
- GitLab аккаунт
- Terraform ≥ 1.6
- kubectl ≥ 1.28
- Helm ≥ 3.14
- yc CLI

### 1. Развертывание инфраструктуры

```bash
# Клонируйте репозиторий
git clone <repo-url>
cd momo-store

# Настройте аутентификацию yc
yc init

# Экспортируйте переменные
export TF_VAR_cloud_id=$(yc config get cloud-id)
export TF_VAR_folder_id=$(yc config get folder-id)
export AWS_access_key_id=<s3_access_key>
export AWS_secret_access_key=<s3_secret_key>

# Создайте S3 для state
yc storage bucket create --name momo-store-tfstate

# Разверните инфраструктуру
cd terraform/environments/prod
terraform init -backend-config="access_key=$TF_VAR_access_key" -backend-config="secret_key=$TF_VAR_secret_key"
terraform apply


##Доступ
Сервис	URL
Приложение	http://158.160.236.119
API	http://158.160.236.119/api
Grafana	http://158.160.236.119/grafana
Prometheus	http://158.160.236.119/prometheus
