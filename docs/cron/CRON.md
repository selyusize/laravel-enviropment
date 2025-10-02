# Scheduler & Background Workers — recommended patterns

Laravel's scheduler and queue workers are central to production readiness. This document outlines reliable patterns for containerized deployments.

## Recommended approaches
- **Host cron invoking container**: simplest and most robust. Add a cron entry on the host to trigger `php artisan schedule:run` every minute:
  ```cron
  * * * * * docker exec laravel-app php /var/www/artisan schedule:run >> /dev/null 2>&1
  ```
- **Dedicated scheduler container**: useful when you want scheduler logic within the compose graph. Use `docker/optional/cron.yml`'s `scheduler` service.
- **Supervisor-based workers**: for queue workers, use Supervisor in a long-running container to ensure processes restart on failure. Use `docker/php/supervisord.conf` as a template.

## Operational notes
- Keep task execution idempotent: tasks may run more than once in failure/retry scenarios.
- Offload heavy work to queues; keep the scheduler controller logic lightweight.
- Monitor worker logs and queue lengths; integrate alerts for backlog growth.
