# JS Fastify Blog в Docker Compose

Учебный проект по курсу «Внедрение и поддержка компьютерных систем»:
упаковка приложения [JS Fastify Blog](https://github.com/hexlet-components/js-fastify-blog)
в Docker Compose с production-образом на Docker Hub, reverse-proxy на Caddy
и базой данных PostgreSQL.

[![Build and Push](https://github.com/ciquine/docker_prj/actions/workflows/push.yml/badge.svg)](https://github.com/ciquine/docker_prj/actions/workflows/push.yml)

## Системные требования

  * Docker (с пакетом docker-compose-plugin)
  * Docker Compose v2 — проверяется командой `docker compose version`
  * `make` (в Linux/macOS входит в состав систем, в Windows — через WSL или `choco install make`)

## Подготовка и запуск

  1. Склонируйте репозиторий и перейдите в папку проекта.
  2. Подготовьте окружение и зависимости (создаёт `.env` из `.env.example`
     и устанавливает зависимости приложения внутри контейнера):

        make setup

  3. Запустите приложение (поднимутся сервисы `app`, `db` и `caddy`):

        make dev

  4. Откройте в браузере: `https://localhost`
     (Caddy использует самоподписанный сертификат, браузер может попросить
     подтвердить исключение безопасности).

## Запуск тестов

Тесты выполняются в отдельном проекте Compose (`blog-test`) со своим томом
базы данных, поэтому данные разработки не затрагиваются:

    make ci

Команда возвращает код завершения тестов: ненулевой, если хотя бы один тест упал.

## Структура проекта

  * `docker-compose.yml` — основная конфигурация: production-сборка (`Dockerfile.production`),
    сервисы `app` и `db` (PostgreSQL с healthcheck и именованным томом), без открытых портов
  * `docker-compose.override.yml` — локальная разработка: сборка из `Dockerfile`,
    монтирование каталога `app/`, порт 8080 и reverse-proxy `caddy` (порты 80/443)
  * `Dockerfile` — базовый образ для разработки (node:26 + pnpm)
  * `Dockerfile.production` — полная сборка приложения с зависимостями и ассетами
  * `services/caddy/Caddyfile` — конфигурация reverse-proxy
  * `app/` — приложение JS Fastify Blog
  * `.github/workflows/push.yml` — CI: тесты через Docker Compose, затем сборка
    и публикация образа на Docker Hub

## Образ на Docker Hub

Образ: https://hub.docker.com/r/ciquine/docker_prj

Образ публикуется после успешных тестов и получает два тега: `latest`
и полный SHA коммита, из которого он собран (`github.sha`).

Узнать коммит, из которого собран образ, и его digest:

    docker buildx imagetools inspect ciquine/docker_prj:latest

Digest опубликованного образа также печатается в сводке (Summary) успешного
запуска workflow на GitHub.