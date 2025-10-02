# MailHog — local SMTP and testing strategy

MailHog provides a safe, local SMTP capture service suitable for development and testing. It prevents test emails from leaving your environment while offering a web UI to inspect messages.

## How to enable
- Add the compose snippet `docker/optional/mailhog.yml` or include it at run-time:
  ```bash
  docker-compose -f docker-compose.yml -f docker/optional/mailhog.yml up -d --build
  ```
- Configure `.env` for SMTP in local development:
  ```env
  MAIL_MAILER=smtp
  MAIL_HOST=mailhog
  MAIL_PORT=1025
  MAIL_USERNAME=null
  MAIL_PASSWORD=null
  MAIL_ENCRYPTION=null
  MAIL_FROM_ADDRESS=dev@example.com
  MAIL_FROM_NAME="Dev"
  ```
- Send a test mail using tinker or an application flow and view it at `http://localhost:8025`.

## Best practices
- Do not use MailHog in production; use a transactional email provider (SendGrid, Mailgun, SES).
- Store production SMTP credentials in secure secret storage (Docker secrets, environment variables, Vault).
