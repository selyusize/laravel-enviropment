# YooKassa Integration — practical integration notes

This guide provides a minimal, secure approach to integrating YooKassa payment flows and handling webhooks reliably.

## Security principles
- All webhook endpoints must validate a signature or HMAC to ensure messages originate from YooKassa.
- Webhooks must be served over HTTPS and respond quickly (acknowledge then queue heavier processing).

## Implementation checklist
1. Install and configure the official SDK via Composer.
2. Store `YOOKASSA_SHOP_ID`, `YOOKASSA_SECRET_KEY`, and `YOOKASSA_WEBHOOK_SECRET` in environment secrets (do not commit them to source control).
3. Create a payment create route that returns the confirmation link or widget for the client.
4. Create a webhook endpoint that:
   - Verifies the signature/HMAC of the incoming payload.
   - Acknowledges receipt (200 OK) quickly.
   - Pushes further processing (order fulfillment, notifications) to a queue worker.
5. Test using a staging domain with a valid TLS certificate or a tunnel (ngrok) that serves HTTPS for local testing.
