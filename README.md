# README

This README documents steps to get the application up and running locally.

Things you may want to cover:

## System dependencies
  install postgres, docker, docker compose

## Docker inialize
Build and start services in detached mode:

```bash
docker compose up --build -d
```

Follow backend logs:

```bash
docker compose logs -f backend
```

Run a one-off Rails console (uses the `backend` service):

```bash
docker compose run --rm backend bin/rails console
```

Stop and remove containers and network (keeps volumes):

```bash
docker compose down
```

## Run tests
```bash
docker compose run --rm backend-test bundle exec rspec
```

## Services
* active job for backround jobs
