# Debian Docker

Простой Docker-образ на базе Debian 12 с инструментами для сети, pentesting и Python.

## Файлы

- **Dockerfile** — образ с: nmap, tcpdump, wireshark, aircrack-ng, iw, python3 + venv, git, neovim и др.  
- **compose.yml** — запускает контейнер с host-сетью, USB и пробросом папок.  
- **install.sh** — установка/сборка образа.  
- **start-docker.sh** — запуск контейнера в интерактивном режиме.  

## Цель

Быстрое развёртывание среды для сетевых экспериментов и Python.
