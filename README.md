# README

This README documents steps to get the application up and running locally.

Things you may want to cover:

- Ruby version
- System dependencies
- Configuration
- Database creation
- Database initialization
- How to run the test suite
- Services (job queues, cache servers, search engines, etc.)
- Deployment instructions

## Docker Compose

Run the application and a Postgres database using Docker Compose (recommended for local development):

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
