# olcRTC Docker

Публичный [образ olcRTC](https://github.com/KlimSemikin/olcrtc-docker/pkgs/container/olcrtc) для `linux/amd64` и `linux/arm64`. Доступны `latest` и теги с номерами версий.

## Docker Compose

Положите рядом с `compose.yaml` свой `server.yaml` с `mode: srv`. Файл должен быть доступен для чтения пользователю контейнера с UID `65532`. [Документация olcRTC](https://github.com/ghostlane-project/olcrtc/blob/v0.17.0/docs/manual.md)

```yaml
services:
  olcrtc:
    image: ghcr.io/klimsemikin/olcrtc:latest
    restart: unless-stopped
    volumes:
      - ./server.yaml:/etc/olcrtc/server.yaml:ro
```

```bash
docker compose pull && docker compose up -d
```

## Публикация

GitHub Actions каждый час проверяет стабильные релизы и обновляет `latest` при выходе новой версии. Для ручной сборки откройте [Actions](https://github.com/KlimSemikin/olcrtc-docker/actions/workflows/publish.yml), нажмите **Run workflow** и укажите `latest` или номер версии.
