# VM Info and Final Checks

## VM

- Provider: VirtualBox
- VM name: `IDZ_VIRTUAL`
- Guest OS: Ubuntu Server 22.04 LTS (`ubuntu/jammy64`)
- vCPU: `2`
- RAM: `2048 MB`
- Disk: `40960 MB`
- Hostname: `idz-vm`

## Network

- Private VM IP: `192.168.56.10`
- SSH NAT forwarding: `127.0.0.1:2222` -> VM `22`
- HTTP NAT forwarding: `127.0.0.1:8080` -> VM `80`
- HTTP inside host-only network: `http://192.168.56.10/`

## SSH

SSH access with non-root user:

```text
ssh -i .vagrant\machines\default\virtualbox\private_key student@192.168.56.10 "whoami && sudo -n true && echo sudo_ok"
student
sudo_ok
```

## Docker Compose

The project runs inside the Linux VM.

```text
NAME        IMAGE                    SERVICE   STATUS
idz_app     traefik/whoami:v1.10.3   app       Up
idz_db      postgres:16-alpine       db        Up (healthy)
idz_proxy   nginx:1.27-alpine        proxy     Up
```

## HTTP Check

```text
curl -I http://192.168.56.10/
HTTP/1.1 200 OK
Server: nginx/1.27.5
```

## PostgreSQL Persistence

Persistence was checked by creating a row in PostgreSQL, restarting the DB container, and selecting the same row again. The full command output is saved in `REPORT.md`.
