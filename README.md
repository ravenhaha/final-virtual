# IDZ Virtualization and Containerization

Проект для итогового домашнего задания по дисциплине "Основы виртуализации и контейнеризации".

Состав:

- `proxy` - nginx reverse proxy, доступен на порту `80` виртуальной машины.
- `app` - простое HTTP-приложение `traefik/whoami`.
- `db` - PostgreSQL с named volume для сохранения данных.

## 0. Автоматическое создание VM через Vagrant

В проект добавлен `Vagrantfile`, который создает VM в VirtualBox:

- Ubuntu Server 22.04 LTS (`ubuntu/jammy64`);
- 2 vCPU;
- 2 GB RAM;
- private IP: `192.168.56.10`;
- port forwarding: `127.0.0.1:8080` -> VM `80`;
- hostname: `idz-vm`.

Запуск на хосте:

```powershell
cd D:\IDZ_VIRTUAL
vagrant up
vagrant ssh
```

SSH-доступ отдельным пользователем:

```powershell
ssh -i .vagrant\machines\default\virtualbox\private_key student@192.168.56.10
```

Скрипт `scripts/provision.sh` автоматически:

- создает пользователя `student` с правами `sudo`;
- устанавливает Docker и Docker Compose v2;
- включает firewall `ufw`;
- разрешает только SSH `22/tcp` и HTTP `80/tcp`;
- запускает `docker compose up -d`.

## 1. Требования к VM

Минимальные параметры виртуальной машины:

- 2 vCPU;
- 2 GB RAM;
- 20 GB disk;
- Linux guest OS: Ubuntu Server 22.04/24.04 LTS или Debian 12;
- SSH-доступ с хоста;
- отдельный пользователь с правами `sudo`;
- включенный firewall, где разрешены только SSH и HTTP.

Пример настройки firewall на Ubuntu/Debian:

```bash
sudo ufw allow OpenSSH
sudo ufw allow 80/tcp
sudo ufw enable
sudo ufw status
```

## 2. Установка Docker

Проверка установленных версий:

```bash
docker --version
docker compose version
```

Если Docker еще не установлен, можно использовать официальный скрипт установки:

```bash
curl -fsSL https://get.docker.com -o get-docker.sh
sudo sh get-docker.sh
sudo usermod -aG docker $USER
newgrp docker
```

## 3. Запуск проекта

В каталоге проекта выполнить:

```bash
docker compose up -d
docker compose ps
```

После запуска приложение должно открываться через nginx:

```bash
curl -I http://<IP_VM>/
curl http://<IP_VM>/
```

Ожидаемый результат: HTTP-ответ от nginx, который проксирует запрос в контейнер `app`.

## 4. Проверка БД и healthcheck

Проверить статус контейнеров:

```bash
docker compose ps
```

У контейнера `idz_db` должен быть статус `healthy`.

## 5. Проверка персистентности PostgreSQL

Создать тестовую таблицу и запись:

```bash
docker compose exec db psql -U idzuser -d idzdb -c "CREATE TABLE IF NOT EXISTS persistence_check (id SERIAL PRIMARY KEY, note TEXT);"
docker compose exec db psql -U idzuser -d idzdb -c "INSERT INTO persistence_check (note) VALUES ('data saved before restart');"
docker compose exec db psql -U idzuser -d idzdb -c "SELECT * FROM persistence_check;"
```

Перезапустить контейнеры:

```bash
docker compose down
docker compose up -d
docker compose exec db psql -U idzuser -d idzdb -c "SELECT * FROM persistence_check;"
```

Если запись осталась в таблице, named volume `pg_data` работает корректно.

## 6. Команды для отчета

Ниже команды, вывод которых нужно добавить в отчет или README перед сдачей:

```bash
hostnamectl
ip a
ssh <user>@<IP_VM>
docker --version
docker compose version
docker compose up -d
docker compose ps
curl -I http://<IP_VM>/
```

Автоматический сбор отчета внутри VM:

```bash
sudo bash /vagrant/scripts/collect-report.sh
```

После выполнения файл `REPORT.md` появится в каталоге проекта на хосте.

## 7. Структура проекта

```text
.
├── docker-compose.yml
├── nginx.conf
├── .env
├── Vagrantfile
├── REPORT.md
├── VM_INFO.md
├── scripts
│   ├── provision.sh
│   └── collect-report.sh
└── README.md
```

## 8. Примечание по безопасности

Файл `.env` приложен в репозиторий только для учебной работы. В реальных проектах секреты не публикуются в GitHub.
