# olcRTC Docker

GitHub Actions собирает olcRTC из исходников [официального релиза](https://github.com/ghostlane-project/olcrtc/releases) для `linux/amd64` и `linux/arm64`. Образ публикуется в GitHub Container Registry с тегами `latest` и номером выбранной версии.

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

## Автоматическая публикация

Каждый час GitHub Actions проверяет последний стабильный релиз olcRTC. Если тег `latest` уже указывает на образ этого релиза, сборка пропускается. Иначе workflow собирает и публикует новый `latest`.

GitHub может отключить расписание после 60 дней без активности в публичном репозитории. Расписание можно снова включить во вкладке Actions.

## Ручная публикация

1. Откройте [Actions → Publish olcRTC container](https://github.com/KlimSemikin/olcrtc-docker/actions/workflows/publish.yml) и нажмите **Run workflow**.
2. Оставьте ветку `main`. В поле `version` оставьте `latest` для последнего стабильного релиза или введите нужную версию, например `0.17.0`.
3. Нажмите **Run workflow** и дождитесь успешного запуска. Если вручную выбрали более раннюю версию, ближайшая проверка вернёт `latest` на последний стабильный релиз. Для закрепления версии укажите числовой тег в `compose.yaml`.
4. Выполните `docker compose pull && docker compose up -d` на сервере.

Пакет [olcrtc](https://github.com/KlimSemikin/olcrtc-docker/pkgs/container/olcrtc) публичный. `docker pull` работает без входа в GHCR.
