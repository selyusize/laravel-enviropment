# Supervisor — configuration and operational guidance

Supervisor runs and monitors background processes like queue workers and the scheduler. It ensures resiliency by restarting crashed processes.

## Deployment guidance
- Include Supervisor in your production PHP image or run a separate worker image with Supervisor installed.
- Place a reliable supervisor config (see `docker/php/supervisord.conf`) and test start/restart commands.
- Ensure logs are persisted to a volume and rotated by logrotate or a centralized logging solution.

## Example maintenance commands
- `supervisorctl status` — view program status.
- `supervisorctl restart all` — restart managed programs.
- `supervisorctl tail -f laravel-worker` — tail worker logs.
