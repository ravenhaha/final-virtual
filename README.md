# Итоговое домашнее задание

Дисциплина: "Основы виртуализации и контейнеризации".

Проект демонстрирует полный сценарий: создание Linux VM, настройка SSH/firewall, установка Docker и запуск набора сервисов через Docker Compose.

## Виртуальная машина

- Платформа: VirtualBox + Vagrant
- Образ: Ubuntu Server 22.04 LTS (`ubuntu/jammy64`)
- Hostname: `idz-vm`
- CPU: 2 vCPU
- RAM: 2048 MB
- Disk: 40960 MB
- IP: `192.168.56.10`

Доступ:

- SSH через Vagrant: `vagrant ssh`
- SSH отдельным пользователем: `student@192.168.56.10`
- HTTP: `http://192.168.56.10/`
- HTTP через port forwarding: `http://127.0.0.1:8080/`

Firewall `ufw` включен. Разрешены только SSH `22/tcp` и HTTP `80/tcp`.

## Состав Docker Compose

Проект запускает 3 контейнера:

- `idz_proxy` - nginx reverse proxy на порту `80`;
- `idz_app` - простое HTTP-приложение `traefik/whoami`;
- `idz_db` - PostgreSQL.

Выполненные требования:

- используется Docker Compose v2;
- создана отдельная bridge-сеть `idz_net`;
- для PostgreSQL используется named volume `pg_data`;
- параметры БД передаются через `.env`;
- пароль БД не хранится в `docker-compose.yml`;
- для proxy и DB задан `restart: unless-stopped`;
- для DB задан `healthcheck`.

## Запуск

На хосте:

```powershell
cd D:\IDZ_VIRTUAL
vagrant up
```

Подключиться к VM:

```powershell
vagrant ssh
```

Проверить контейнеры внутри VM:

```bash
cd /vagrant
docker compose ps
```

Проверить приложение:

```bash
curl -I http://192.168.56.10/
curl http://192.168.56.10/
```

## Проверка персистентности БД

```bash
docker compose exec db psql -U idzuser -d idzdb -c "CREATE TABLE IF NOT EXISTS persistence_check (id SERIAL PRIMARY KEY, note TEXT);"
docker compose exec db psql -U idzuser -d idzdb -c "INSERT INTO persistence_check (note) VALUES ('data saved before restart');"
docker compose exec db psql -U idzuser -d idzdb -c "SELECT * FROM persistence_check;"

docker compose restart db
docker compose exec db psql -U idzuser -d idzdb -c "SELECT * FROM persistence_check;"
```

После перезапуска контейнера запись остается в таблице, так как данные PostgreSQL хранятся в named volume.

## Отчетные файлы

- `REPORT.md` - реальные выводы команд `hostnamectl`, `ip a`, `docker --version`, `docker compose version`, `docker compose ps`, `curl -I` и проверка БД.
- `VM_INFO.md` - краткая информация о VM, сети, SSH и итоговых проверках.

## Структура

```text
.
├── docker-compose.yml
├── nginx.conf
├── .env
├── Vagrantfile
├── REPORT.md
├── VM_INFO.md
└── scripts
    ├── provision.sh
    └── collect-report.sh
```
