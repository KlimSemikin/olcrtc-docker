# olcRTC Docker

GitHub Actions собирает olcRTC из исходников [релиза v0.17.0](https://github.com/ghostlane-project/olcrtc/releases/tag/v0.17.0) для `linux/amd64` и `linux/arm64`. Образ публикуется в GitHub Container Registry с тегами `latest` и `0.17.0`.

```bash
docker pull ghcr.io/klimsemikin/olcrtc:latest
```

В Docker Compose укажите образ и смонтируйте свой `server.yaml` с `mode: srv`. Параметры сервера описаны в [документации olcRTC](https://github.com/ghostlane-project/olcrtc/blob/v0.17.0/docs/manual.md).

```yaml
services:
  olcrtc:
    image: ghcr.io/klimsemikin/olcrtc:latest
    restart: unless-stopped
    volumes:
      - ./server.yaml:/etc/olcrtc/server.yaml:ro
```

Файл конфигурации должен быть доступен для чтения пользователю контейнера с UID `65532`. Храните `server.yaml` с ключами на сервере.

```bash
docker compose pull
docker compose up -d
```

Для обновления версии поменяйте `OLCRTC_VERSION` и `OLCRTC_COMMIT` в `.github/workflows/publish.yml`. Публикация запускается при изменении workflow или Dockerfile в `main`, также доступен ручной запуск из вкладки Actions.

GitHub создаёт пакет с видимостью Private. Для скачивания без входа откройте настройки пакета `olcrtc` и выберите Public. [Документация GitHub Packages](https://docs.github.com/en/packages/learn-github-packages/configuring-a-packages-access-control-and-visibility).
