# README

## API

It has one endpoint with parameters:
* `api/v1/exhange_rates` returns the latest 100 known rates per provider
* `api/v1/exhange_rates?date=YYYY-MM-DD` returns rates per provider for this date
* `api/v1/exhange_rates?from=YYYY-MM-DD&to=YYYY-MM-DD` returns rates per provider for those days
For more information visit tests: spec/requests/v1/exchange_rates_spec.rb

## Services
We are Czech National Bank as a provider to populate exchange rates(Rate model).
The population happens by scheduling a ImportDailyCnbRatesJob job each working day through the solid queue.
See config/recurring.yml

This README documents steps to get the application up and running locally.

## System dependencies
  install postgres, docker, docker compose

## Docker initialize
Build and start services in detached mode:

```bash
docker compose up --build -d backend jobs db
```

Follow backend logs:

```bash
docker compose logs -f backend
```

Run a one-off Rails console (uses the `backend`, `jobs` services):

```bash
docker compose run --rm backend bin/rails c
docker compose run --rm jobs bin/rails c
```

Stop and remove containers and network (keeps volumes):

```bash
docker compose down
```
to full clean-up
```bash
docker compose down
docker volume rm exchange_rate_provider_data exchange_rate_provider_gems
docker images --format "{{.Repository}}:{{.Tag}}" | grep '^exchange_rate_provider' | xargs -r docker rmi
```

## Run tests
```bash
docker compose run --rm backend-test bundle exec rspec
```

## TIPS
* to validate that jobs and backend containers have proper DB set up:
```ruby
exchange-rate-provider(dev):003> p Rate.connection_db_config.database # should route to prime DB
"exchange_rate_provider_development"
exchange-rate-provider(dev):004> p SolidQueue::Job.connection_db_config.database # should route to queue DB
"exchange_rate_provider_development_queue"
```