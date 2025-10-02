# Supplementary README — concise operational notes

This file summarizes optional components and how to enable them during development.

- MailHog: `docker/optional/mailhog.yml` — run with `-f` to capture emails locally.
- Redis: `docker/optional/redis.yml` — run with `-f` to enable caching and queues.
- Certbot: `docker/optional/certbot.yml` — used for certificate issuance with a persistent `./certbot/conf` volume.
- Scheduler/Worker: `docker/optional/cron.yml` — demonstrates dedicated scheduler and worker services.

Use `docker-compose -f docker-compose.yml -f docker/optional/<service>.yml up -d --build` to start development stacks that include the optional service.
