# tic-tac-toe infra

Монорепо: сервисы, shared-модули, proto и документация подключены как git-субмодули;
pnpm workspaces + turborepo. Точка входа для всех операций — `make`.

## Запуск на чистом клоне

```sh
make install                  # субмодули (только неинициализированные), .env из .env.dist,
                              # docker-compose.yml из .dist, генерация proto
docker compose build
docker compose up -d
curl http://localhost:9090/gateway/health   # "status":1 — всё поднялось
```

## Сборка сервиса вне docker

Сгенерированный код не коммитится: `src/contracts/proto` (ts-proto) и Prisma Client.
Перед `pnpm --filter <svc> build` / `tsc` их нужно сгенерировать, иначе сборка падает
на отсутствующих типах:

```sh
make proto-generate
make prisma-generate
```

Prisma Client общий для всего workspace: каждый `prisma generate` перезаписывает его,
поэтому при сборке нескольких сервисов подряд генерируйте клиент сервиса прямо перед его сборкой
(`cd services/server/<svc> && pnpm exec prisma generate`). Docker-сборка делает это сама.

## Миграции

- `make migrate [service=<svc>]` — `prisma migrate dev` в контейнере, **интерактивная**:
  для локальной разработки, в CI не подходит.
- `make prod-migrate` — неинтерактивное применение миграций (predeploy-образы) для CI/прода.

## Тесты

`make test` — jest всех пакетов со скриптом `test`: сервисы из docker compose — в их
контейнерах, остальные пакеты (`services/infra/*`) — на хосте.

`make check-layers` — `application/` сервисов не импортирует `infrastructure/`
(правило слоёв, см. `docs/workflow/architecture.md`); выполняется перед `make test`.
