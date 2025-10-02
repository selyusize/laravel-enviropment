# Redis — configuration and use cases

Redis is recommended for: cache, session storage (for larger applications), and Laravel queues. It is fast and well-supported.

## Enabling Redis locally
- Use the provided snippet: `docker/optional/redis.yml` and include it at startup:
  ```bash
  docker-compose -f docker-compose.yml -f docker/optional/redis.yml up -d
  ```
- Set environment variables in `.env`:
  ```env
  CACHE_DRIVER=redis
  QUEUE_CONNECTION=redis
  REDIS_HOST=redis
  REDIS_PORT=6379
  ```
- For production, consider managed Redis services or dedicated Redis instances with persistence and monitoring (Redis Sentinel or managed cloud offerings).

## Horizon
- For improved queue management, use Laravel Horizon (Redis only). It provides dashboards, metrics, and process supervision.
