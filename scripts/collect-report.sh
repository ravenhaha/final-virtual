#!/usr/bin/env bash
set -euo pipefail

cd /vagrant

{
  echo "# VM Report"
  echo
  echo "Generated: $(date -Is)"
  echo

  echo "## hostnamectl"
  echo '```text'
  hostnamectl
  echo '```'
  echo

  echo "## ip a"
  echo '```text'
  ip a
  echo '```'
  echo

  echo "## SSH access"
  echo '```text'
  echo "SSH from host: vagrant ssh"
  echo "SSH private network target: ssh student@192.168.56.10"
  echo "HTTP private network URL: http://192.168.56.10/"
  echo "HTTP forwarded URL from host: http://127.0.0.1:8080/"
  echo '```'
  echo

  echo "## docker --version"
  echo '```text'
  docker --version
  echo '```'
  echo

  echo "## docker compose version"
  echo '```text'
  docker compose version
  echo '```'
  echo

  echo "## docker compose ps"
  echo '```text'
  docker compose ps
  echo '```'
  echo

  echo "## curl -I http://192.168.56.10/"
  echo '```text'
  curl -I http://192.168.56.10/
  echo '```'
  echo

  echo "## PostgreSQL persistence check"
  echo '```text'
  docker compose exec -T db psql -U idzuser -d idzdb -c "CREATE TABLE IF NOT EXISTS persistence_check (id SERIAL PRIMARY KEY, note TEXT);"
  docker compose exec -T db psql -U idzuser -d idzdb -c "INSERT INTO persistence_check (note) VALUES ('data saved before restart');"
  docker compose exec -T db psql -U idzuser -d idzdb -c "SELECT * FROM persistence_check;"
  docker compose restart db
  sleep 10
  docker compose exec -T db psql -U idzuser -d idzdb -c "SELECT * FROM persistence_check;"
  echo '```'
} >REPORT.md

echo "Report saved to /vagrant/REPORT.md"
