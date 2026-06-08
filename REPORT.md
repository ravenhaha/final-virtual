# VM Report

Generated: 2026-06-08T09:50:17+00:00

## hostnamectl
```text
 Static hostname: idz-vm
       Icon name: computer-vm
         Chassis: vm
      Machine ID: d28bd5dfeb8642bd9fbca0db5b016503
         Boot ID: 0c9eec9b26264d56a647c539a771eb6e
  Virtualization: oracle
Operating System: Ubuntu 22.04.5 LTS
          Kernel: Linux 5.15.0-173-generic
    Architecture: x86-64
 Hardware Vendor: innotek GmbH
  Hardware Model: VirtualBox
```

## ip a
```text
1: lo: <LOOPBACK,UP,LOWER_UP> mtu 65536 qdisc noqueue state UNKNOWN group default qlen 1000
    link/loopback 00:00:00:00:00:00 brd 00:00:00:00:00:00
    inet 127.0.0.1/8 scope host lo
       valid_lft forever preferred_lft forever
    inet6 ::1/128 scope host 
       valid_lft forever preferred_lft forever
2: enp0s3: <BROADCAST,MULTICAST,UP,LOWER_UP> mtu 1500 qdisc fq_codel state UP group default qlen 1000
    link/ether 02:aa:f8:fc:c7:1b brd ff:ff:ff:ff:ff:ff
    inet 10.0.2.15/24 metric 100 brd 10.0.2.255 scope global dynamic enp0s3
       valid_lft 86207sec preferred_lft 86207sec
    inet6 fd17:625c:f037:2:aa:f8ff:fefc:c71b/64 scope global dynamic mngtmpaddr noprefixroute 
       valid_lft 86208sec preferred_lft 14208sec
    inet6 fe80::aa:f8ff:fefc:c71b/64 scope link 
       valid_lft forever preferred_lft forever
3: enp0s8: <BROADCAST,MULTICAST,UP,LOWER_UP> mtu 1500 qdisc fq_codel state UP group default qlen 1000
    link/ether 08:00:27:48:0c:ab brd ff:ff:ff:ff:ff:ff
    inet 192.168.56.10/24 brd 192.168.56.255 scope global enp0s8
       valid_lft forever preferred_lft forever
    inet6 fe80::a00:27ff:fe48:cab/64 scope link 
       valid_lft forever preferred_lft forever
4: docker0: <NO-CARRIER,BROADCAST,MULTICAST,UP> mtu 1500 qdisc noqueue state DOWN group default 
    link/ether 2a:f8:fb:42:21:90 brd ff:ff:ff:ff:ff:ff
    inet 172.17.0.1/16 brd 172.17.255.255 scope global docker0
       valid_lft forever preferred_lft forever
5: br-a3949876d98f: <BROADCAST,MULTICAST,UP,LOWER_UP> mtu 1500 qdisc noqueue state UP group default 
    link/ether ba:1b:7c:04:3b:6f brd ff:ff:ff:ff:ff:ff
    inet 172.19.0.1/16 brd 172.19.255.255 scope global br-a3949876d98f
       valid_lft forever preferred_lft forever
    inet6 fe80::b81b:7cff:fe04:3b6f/64 scope link 
       valid_lft forever preferred_lft forever
6: veth9c5951e@if2: <BROADCAST,MULTICAST,UP,LOWER_UP> mtu 1500 qdisc noqueue master br-a3949876d98f state UP group default 
    link/ether f2:3b:62:15:57:d8 brd ff:ff:ff:ff:ff:ff link-netnsid 0
    inet6 fe80::f03b:62ff:fe15:57d8/64 scope link 
       valid_lft forever preferred_lft forever
7: veth27231c4@if2: <BROADCAST,MULTICAST,UP,LOWER_UP> mtu 1500 qdisc noqueue master br-a3949876d98f state UP group default 
    link/ether 26:08:e0:43:c0:c6 brd ff:ff:ff:ff:ff:ff link-netnsid 1
    inet6 fe80::2408:e0ff:fe43:c0c6/64 scope link 
       valid_lft forever preferred_lft forever
8: veth5483383@if2: <BROADCAST,MULTICAST,UP,LOWER_UP> mtu 1500 qdisc noqueue master br-a3949876d98f state UP group default 
    link/ether ea:0a:e0:04:3e:48 brd ff:ff:ff:ff:ff:ff link-netnsid 2
    inet6 fe80::e80a:e0ff:fe04:3e48/64 scope link 
       valid_lft forever preferred_lft forever
```

## SSH access
```text
SSH from host: vagrant ssh
SSH private network target: ssh student@192.168.56.10
HTTP private network URL: http://192.168.56.10/
HTTP forwarded URL from host: http://127.0.0.1:8080/
```

## docker --version
```text
Docker version 29.5.3, build d1c06ef
```

## docker compose version
```text
Docker Compose version v5.1.4
```

## docker compose ps
```text
NAME        IMAGE                    COMMAND                  SERVICE   CREATED         STATUS                   PORTS
idz_app     traefik/whoami:v1.10.3   "/whoami"                app       3 minutes ago   Up 3 minutes             80/tcp
idz_db      postgres:16-alpine       "docker-entrypoint.s…"   db        3 minutes ago   Up 3 minutes (healthy)   5432/tcp
idz_proxy   nginx:1.27-alpine        "/docker-entrypoint.…"   proxy     3 minutes ago   Up 3 minutes             0.0.0.0:80->80/tcp, [::]:80->80/tcp
```

## curl -I http://192.168.56.10/
```text
HTTP/1.1 200 OK
Server: nginx/1.27.5
Date: Mon, 08 Jun 2026 09:52:14 GMT
Content-Type: text/plain; charset=utf-8
Content-Length: 269
Connection: keep-alive

```

## PostgreSQL persistence check
```text
CREATE TABLE
INSERT 0 1
 id |           note            
----+---------------------------
  1 | data saved before restart
(1 row)

 id |           note            
----+---------------------------
  1 | data saved before restart
(1 row)

```
