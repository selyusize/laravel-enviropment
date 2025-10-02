# Certbot and TLS — practical guidance for issuance and renewal

This file explains a practical, repeatable workflow for obtaining and renewing TLS certificates using Certbot in environments where you control the server and can serve ACME challenges via nginx.

## Key principles
- Use webroot-based challenge method for automation-friendly flows.
- Store Certbot state (config, live certificates) on a persistent volume (e.g., `./certbot/conf`).
- Renew certificates periodically (e.g., daily cron) and reload nginx after successful renewal.

## Recommended workflow (server)
1. Ensure DNS A/AAAA records for the domain point to your server IP.
2. Ensure nginx in production is configured to serve `/.well-known/acme-challenge` from the webroot directory mounted to Certbot (e.g., `./certbot/www`).
3. Issue certificate (example command executed on server in project root):
   ```bash
   docker run --rm -v $(pwd)/certbot/www:/var/www/certbot -v $(pwd)/certbot/conf:/etc/letsencrypt certbot/certbot certonly --webroot -w /var/www/certbot -d your-domain.com --email you@example.com --agree-tos --non-interactive
   ```
4. After issuance, verify certificate files exist under `./certbot/conf/live/your-domain.com/` and reload nginx:
   ```bash
   docker-compose -f docker-compose.prod.yml exec nginx nginx -s reload
   ```
5. Schedule renewal using `docker/certbot/renew_cert.sh` executed by the host cron (not inside ephemeral containers):
   ```cron
   0 2 * * * /usr/bin/docker exec certbot /path/to/renew_script.sh >> /var/log/certbot_renew.log 2>&1
   ```
   Or run `docker run --rm certbot/certbot renew` against the same mounted `./certbot/conf` volume.
